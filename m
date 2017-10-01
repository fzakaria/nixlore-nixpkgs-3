From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install -I is broken
Date: Sun, 01 Oct 2017 18:15:48 +0000
Message-ID: <29986.c333395578@nixpkgs.nixlore.dev>
In-Reply-To: <29986@nixpkgs.nixlore.dev>
References: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986#issuecomment-333395578
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps (but not documented, I'll try this out when I get the chance). But my bigger concern is that it's reasonable to assume that if I add a channel before `nixos-install` via `nix-channel --add https://github.com/foo/overlay/archive/master.tar.gz overlay` it'll be used in the installation process, but it's not.
