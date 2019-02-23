From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeC: fix finding of libraries
Date: Sat, 23 Feb 2019 10:23:22 +0000
Message-ID: <56203.c466636190@nixpkgs.nixlore.dev>
In-Reply-To: <56203@nixpkgs.nixlore.dev>
References: <56203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203#issuecomment-466636190
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know how to use stdenv in this case, would be very happy for an example.

apart from that, I'm not obliged to let these stay inside of nixpkgs, but the nix lib functions and nixos are also part of the nixpkgs repository. I'm not really sure where the differentiation of "part of nixpkgs" should be made. For now, I want people to use it inside a `shell.nix` easily without to much hassle. IMHO they don't do any harm inside of nixpkgs and the amount of code/code-changes is quite small. But if someone wants them removed I won't complain.
