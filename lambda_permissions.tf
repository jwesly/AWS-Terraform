# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "ServeEtymologiesLambda-role-2o34ldok/arn:aws:iam::994969863268:policy/service-role/AWSLambdaBasicExecutionRole-78d944e4-3318-4a6d-84d5-dd4048d8ce57"
resource "aws_iam_role_policy_attachment" "serve_etymologies_lambda" {
  policy_arn = "arn:aws:iam::994969863268:policy/service-role/AWSLambdaBasicExecutionRole-78d944e4-3318-4a6d-84d5-dd4048d8ce57"
  role       = "ServeEtymologiesLambda-role-2o34ldok"
}

resource "aws_iam_policy" "serve_etymologies_lambda_perms" {
  delay_after_policy_creation_in_ms = null
  description                       = null
  name                              = "AWSLambdaBasicExecutionRole-78d944e4-3318-4a6d-84d5-dd4048d8ce57"
  path                              = "/service-role/"
  policy = jsonencode({
    Statement = [{
      Action   = "logs:CreateLogGroup"
      Effect   = "Allow"
      Resource = "arn:aws:logs:us-west-2:994969863268:*"
      }, {
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = ["arn:aws:logs:us-west-2:994969863268:log-group:/aws/lambda/ServeEtymologiesLambda:*"]
      }, {
      Action   = ["dynamodb:BatchGetItem", "dynamodb:GetItem"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:us-west-2:994969863268:table/merriam-webster-etymologies", "arn:aws:dynamodb:us-west-2:994969863268:table/english-words"]
      Sid      = "Statement1"
      }, {
      Action   = ["sqs:SendMessage"]
      Effect   = "Allow"
      Resource = ["arn:aws:sqs:us-west-2:994969863268:FetchEtymologyQueue"]
      Sid      = "Statement2"
    }]
    Version = "2012-10-17"
  })
  tags     = {}
  tags_all = {}
}

# __generated__ by Terraform from "FetchEtymologyLambdaRole/arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
resource "aws_iam_role_policy_attachment" "fetch_etymology_basic" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  role       = "FetchEtymologyLambdaRole"
}

# __generated__ by Terraform from "FetchEtymologyLambdaRole/arn:aws:iam::994969863268:policy/FetchEtymologyLambdaRolePolicy"
resource "aws_iam_role_policy_attachment" "fetch_etymology_custom" {
  policy_arn = "arn:aws:iam::994969863268:policy/FetchEtymologyLambdaRolePolicy"
  role       = "FetchEtymologyLambdaRole"
}

resource "aws_iam_policy" "fetch_etymology" {
  name = "FetchEtymologyLambdaRolePolicy"
  policy=jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Sid": "Statement1",
        "Effect": "Allow",
        "Action": [
            "dynamodb:PutItem"
        ],
        "Resource": [
            "arn:aws:dynamodb:us-west-2:994969863268:table/english-words",
            "arn:aws:dynamodb:us-west-2:994969863268:table/merriam-webster-etymologies"
        ]
      },
      {
        "Sid": "Statement2",
        "Effect": "Allow",
        "Action": [
            "sqs:ReceiveMessage",
            "sqs:DeleteMessage",
            "sqs:GetQueueAttributes"
        ],
        "Resource": [
            "arn:aws:sqs:us-west-2:994969863268:FetchEtymologyQueue"
        ]
      }
    ]
  })
}

# __generated__ by Terraform from "LoadDictionaryFromS3-role-57glyqiy/arn:aws:iam::994969863268:policy/service-role/AWSLambdaBasicExecutionRole-1b0eb66f-10cb-41a3-b261-d0de18e09413"
resource "aws_iam_role_policy_attachment" "load_dictionary_lambda" {
  policy_arn = "arn:aws:iam::994969863268:policy/service-role/AWSLambdaBasicExecutionRole-1b0eb66f-10cb-41a3-b261-d0de18e09413"
  role       = "LoadDictionaryFromS3-role-57glyqiy"
}

resource "aws_iam_policy" "load_dictionary_lambda_perms" {
  delay_after_policy_creation_in_ms = null
  description                       = null
  name                              = "AWSLambdaBasicExecutionRole-1b0eb66f-10cb-41a3-b261-d0de18e09413"
  path                              = "/service-role/"
  policy = jsonencode({
    Statement = [{
      Action   = "logs:CreateLogGroup"
      Effect   = "Allow"
      Resource = "arn:aws:logs:us-west-2:994969863268:*"
      }, {
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = ["arn:aws:logs:us-west-2:994969863268:log-group:/aws/lambda/LoadDictionaryFromS3:*"]
      }, {
      Action   = ["dynamodb:BatchWriteItem", "dynamodb:PutItem"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:us-west-2:994969863268:table/english-words"]
      Sid      = "Statement1"
      }, {
      Action   = ["s3:GetObject"]
      Effect   = "Allow"
      Resource = ["arn:aws:s3:::english-dictionaries*"]
      Sid      = "Statement2"
    }]
    Version = "2012-10-17"
  })
  tags     = {}
  tags_all = {}
}