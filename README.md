# Food Calorie Telegram Bot

A Telegram bot that recognizes food in a photo and estimates its calories and macros.

## Demo

<p align="center">
  <img src="https://github.com/azerrr18/Computer-vision/blob/main/Screenshot_20261126_203705_Telegram.jpg" width="350" alt="Bot reply example">
</p>

## Features

- Recognizes up to **400 food products** from a single photo
- Returns calories and macros (protein, fat, carbs) for each detected item
- Simple chat interface: just send a photo

## How it works

1. User sends a food photo to the bot
2. YOLOv8 detects the products in the image
3. Nutrition data is looked up in a local SQLite database (populated from the USDA FoodData Central API)
4. The bot replies with the detected items and their calories

## Tech Stack

Python, aiogram, YOLOv8 (Ultralytics), SQLite, USDA FoodData Central API

## Setup

\`\`\`bash
git clone https://github.com/azerrr18/Computer-vision.git
cd Computer-vision
pip install -r requirements.txt
\`\`\`

Create a `.env` file:

\`\`\`
BOT_TOKEN=your_telegram_bot_token
\`\`\`

Run:

\`\`\`bash
python [yolo.py]
\`\`\`

## Author

Azer — [GitHub](https://github.com/azerrr18)
