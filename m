From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Wed, 10 Jul 2019 22:34:37 +0000
Message-ID: <63627.c510256238@nixpkgs.nixlore.dev>
In-Reply-To: <63627@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#issuecomment-510256238
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke my system (NixOS @ channels/nixos-unstable):

```
$ nix-shell -p libreoffice

anonymous function at /home/jb55/nixpkgs/pkgs/development/libraries/gstreamer/default.nix:1:1 called without required argument 'CoreServices'
```
