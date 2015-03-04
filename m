From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] profanity: 0.4.5 -> 0.4.6
Date: Wed, 04 Mar 2015 21:00:20 +0000
Message-ID: <6661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6661
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes include:
- 16 colour support
- UI preferences included in themes (http://www.profanity.im/themes.html)
- Roster panel in console window
- Word wrapping
- Configure time display in main window
- Set default account for /connect
- Contact presence and resource displayed in titlebar
- Ability to override resource when sending messages
- Chat session handling in line with http://xmpp.org/rfcs/rfc6121.html#message-chat
- Lower CPU usage during periods of inactivity
- Keychain/keyring integration using account eval_password property
- Fixed remote code execution bug on OSX when desktop notifications configured to show message text

Most new UI features are enabled by default but can be disabled with the relevant preference command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6661
base-commit: 16d8a67e7569fb643276be4d7a2c259b60997d17
