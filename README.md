# denwix-bot-runner

Runs a Telegram advertising bot on GitHub Actions every 30 minutes.

- `app.enc` - the bot and its ads, encrypted
- `state.enc` - the chats it posts in and its schedule, encrypted
- `error.enc` - log of the last failed run, encrypted
- `run.sh`, `box.sh` - run the bot, open and seal the encrypted files

Secrets: `BOT_TOKEN`, `BUNDLE_KEY`.

`watch.sh` checks every 3 hours that the workflows in `watch.txt` still succeed, and opens an issue if not.
