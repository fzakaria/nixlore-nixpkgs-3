From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Wed, 14 Nov 2018 15:20:28 +0000
Message-ID: <50300.c438699293@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-438699293
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think that adding a symlink like `/run/next-boot-system` would be a way to fix this.
