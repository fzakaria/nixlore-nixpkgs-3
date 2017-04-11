From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip relies on file extension in URL which breaks with URL downloaders
Date: Tue, 11 Apr 2017 16:56:29 +0000
Message-ID: <24831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24831
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I for example point `fetchzip` at https://plugins.jetbrains.com/plugin/download?updateId=33637, it will complain that it doesn't know how to extract the file. The question mark also confuses it but if you set `name` it at least is fine about that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24831
