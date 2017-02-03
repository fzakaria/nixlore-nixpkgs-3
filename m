From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Fri, 03 Feb 2017 04:59:52 +0000
Message-ID: <22381.c277165148@nixpkgs.nixlore.dev>
In-Reply-To: <22381@nixpkgs.nixlore.dev>
References: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381#issuecomment-277165148
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing `enableContribAndExtras` should be enough - you don't need the explicit `extraPackages` configuration.
