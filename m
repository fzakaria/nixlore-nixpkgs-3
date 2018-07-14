From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.plasma5: Update start menu with an activationScript
Date: Sat, 14 Jul 2018 18:13:01 +0000
Message-ID: <42910.c405040539@nixpkgs.nixlore.dev>
In-Reply-To: <42910@nixpkgs.nixlore.dev>
References: <42910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42910#issuecomment-405040539
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about patching startkde instead? Then we don't need to resort to su.

We already do that, but like @bkchr said, we want this to happen without restarting the display manager if the user runs `nixos-rebuild switch`.
