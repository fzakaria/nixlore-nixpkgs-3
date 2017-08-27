From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Sun, 27 Aug 2017 12:40:20 +0000
Message-ID: <28053.c325195916@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-325195916
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GDM the following seems to change on every rebuild when I set the icons to a static path:

```
 [Service]
-Environment="GDM_SESSIONS_DIR=/nix/store/y880fcvp5zhkv0rkzz7zp4y4lm0vbaj4-desktops"
+Environment="GDM_SESSIONS_DIR=/nix/store/d3swfp1c27rywzcd9k7v93f5qvx0f7bd-desktops"
```
