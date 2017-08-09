From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: substituteAll should fail if you pass in uppercase variables
Date: Wed, 09 Aug 2017 19:47:18 +0000
Message-ID: <28086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28086
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying substituter ignores uppercase variable names (intentionally, per https://github.com/NixOS/nixpkgs/issues/9482) so we should tell people that if they pass in uppercase variables, things are going to break.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28086
