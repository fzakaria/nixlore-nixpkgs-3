From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cut-the-crap: init at 1.0.0
Date: Fri, 17 Apr 2020 14:20:11 +0000
Message-ID: <85438.c615271516@nixpkgs.nixlore.dev>
In-Reply-To: <85438@nixpkgs.nixlore.dev>
References: <85438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85438#issuecomment-615271516
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

If this is a generally useful program, you may want to send another PR adding `cut-the-crap` to the top level.

Then, people can install it just by doing `nix-build -A cut-the-crap` (instead of `nix-build -A haskellPackages.cut-the-crap`).
