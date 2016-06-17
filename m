From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper.sh complaints about impure path when /nix is a symlink
Date: Fri, 17 Jun 2016 20:43:18 +0000
Message-ID: <16298.c226876691@nixpkgs.nixlore.dev>
In-Reply-To: <16298@nixpkgs.nixlore.dev>
References: <16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16298#issuecomment-226876691
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried using bind mount instead of link? In my setup I mount /nix/store as separate partition and don't have (such) problems
