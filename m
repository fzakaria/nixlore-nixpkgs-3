From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Mon, 17 Jul 2017 14:42:51 +0000
Message-ID: <26818.c315776257@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315776257
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: nixos-unstble branch in nixpkgs-channels is at a rather new commit 1e1472ed93e that doesn't correspond to what's in http://nixos.org/channels/nixos-unstable.  I suspect all this is due to non-atomicity of the mirroring script (in combination with some error).
