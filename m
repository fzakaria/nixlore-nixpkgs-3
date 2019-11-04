From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP 7.4
Date: Mon, 04 Nov 2019 15:34:04 +0000
Message-ID: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Would like to test applications with PHP 7.4.
I tried it myself and did overrideAttrs on php73 and changed the sources to php7.4. 
But it fails every time with this line https://github.com/php/php-src/blob/5d6e923d46a89fe9cd8fb6c3a6da675aa67197b4/ext/mysqli/mysqli.c#L665
I guess MYSQL_VERSION_ID is not defined. But I don't know why 🙈

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72780
