From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update phantomjs to 2.1.1?
Date: Tue, 31 May 2016 11:52:00 +0000
Message-ID: <15858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15858
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many npm packages now depend on [phantomjs-prebuilt](https://www.npmjs.com/package/phantomjs-prebuilt) which will try to install phantomjs `2.1.1` (from the [official GitHub repository](https://github.com/ariya/phantomjs/)).

Since Nixos has issues running the prebuilt version of phantomjs, it would be nice to update phantomjs to 2.1.1.

/cc @aflatter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15858
