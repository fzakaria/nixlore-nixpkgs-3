From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.nohotcorner: drop
Date: Wed, 09 Oct 2019 20:39:58 +0000
Message-ID: <70880.c540184099@nixpkgs.nixlore.dev>
In-Reply-To: <70880@nixpkgs.nixlore.dev>
References: <70880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70880#issuecomment-540184099
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested

```
nix-build -A gnomeExtensions.nohotcorner
error: removed 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.
```
