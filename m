From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: Read correct mountpoints
Date: Sat, 06 Sep 2014 01:00:44 +0000
Message-ID: <3961.c54697801@nixpkgs.nixlore.dev>
In-Reply-To: <3961@nixpkgs.nixlore.dev>
References: <3961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3961#issuecomment-54697801
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes a bug which causes `nixos-rebuild` to always generate incorrect grub configurations.
