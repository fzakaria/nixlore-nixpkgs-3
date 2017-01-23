From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/printing/cupsd.nix is broken: fails to wire in (correctly installed) ghostscript
Date: Mon, 23 Jan 2017 17:01:43 +0000
Message-ID: <22062.c274548231@nixpkgs.nixlore.dev>
In-Reply-To: <22062@nixpkgs.nixlore.dev>
References: <22062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22062#issuecomment-274548231
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `nixos-rebuild` should warn on stale files in `/etc`.
