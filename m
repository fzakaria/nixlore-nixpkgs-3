From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on i3 config on nixos-unstable channel
Date: Sat, 05 Oct 2019 07:25:00 +0000
Message-ID: <70436.c538625487@nixpkgs.nixlore.dev>
In-Reply-To: <70436@nixpkgs.nixlore.dev>
References: <70436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70436#issuecomment-538625487
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the evaluation is done by nix-daemon, which runs as root on a multi-user environment.

Which user is calling nixos-rebuild, root or somebody else?
