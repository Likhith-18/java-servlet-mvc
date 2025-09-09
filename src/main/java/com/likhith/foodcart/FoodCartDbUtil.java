package com.likhith.foodcart;

import java.sql.Statement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FoodCartDbUtil {
	public static List<Food> getFoodList() throws ClassNotFoundException, SQLException{
		ArrayList<Food> foodItems = new ArrayList<Food>();
		String url = "jdbc:postgresql://localhost:5433/demo";
		String username = "likhith";
		String pass = "likhith";
		//load postgresql driver
		Class.forName("org.postgresql.Driver");
		
		//get connection
		Connection conn = DriverManager.getConnection(url,username,pass);
		
		//create statement
		Statement stmt = conn.createStatement();
		
		//execute statement
		ResultSet rs = stmt.executeQuery("select id,name,price from foodcart");
		
		while(rs.next()) {
			int id = rs.getInt(1);
			String name = rs.getString(2);
			float price = rs.getFloat(3);
			
			foodItems.add(new Food(id, name, price));
		}
		return foodItems;
	}
}
