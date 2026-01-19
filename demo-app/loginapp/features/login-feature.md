# Feature :: login 

## Input
| input  |  type | validation rules  | 
|--------|-------|-------------------|
| username  | plain text  |  required, length 5-15 charecters, Aa-Zz only |
| password  | plain test   |  required, minimun length 8 charecters |   

## Process
1. Check login data from REST API via HTTP protocol => Login API
2. If success with 200 then Show Firstname and Lastname in next screen
3. If not success then Show Error message "Can not login to system and show button to login again"

### API Specification of Login API
```
POST https://dummyjson.com/auth/login
Request header
 - Content-Type: application/json
Request body
{
    "username": "input username",
    "password": "input password"
}

Response with Success = 200
{
  "id": 1,
  "username": "emilys",
  "email": "emily.johnson@x.dummyjson.com",
  "firstName": "Emily",
  "lastName": "Johnson",
  "gender": "female",
  "image": "https://dummyjson.com/icon/emilys/128",
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...", // JWT accessToken (for backward compatibility) in response and cookies
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..." // refreshToken in response and cookies
}
```
