From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #25723: Remove old GNU libstdc++ for qtbase
Date: Sun, 14 May 2017 12:05:01 +0000
Message-ID: <25769.c301307834@nixpkgs.nixlore.dev>
In-Reply-To: <25769@nixpkgs.nixlore.dev>
References: <25769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25769#issuecomment-301307834
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These still fail for me, but I'm pretty sure that was the case before.

```
pkgs.qt5.full.x86_64-darwin
pkgs.qt5.qtscript.x86_64-darwin
pkgs.qt5.qttools.x86_64-darwin
pkgs.qt5.qttranslations.x86_64-darwin
pkgs.qt5.qtwebengine.x86_64-darwin
pkgs.qt5.qtwebkit.x86_64-darwin
```
