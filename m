From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pharo: Simple fix for Iceberg
Date: Wed, 19 Dec 2018 05:50:41 +0000
Message-ID: <52466.c448477728@nixpkgs.nixlore.dev>
In-Reply-To: <52466@nixpkgs.nixlore.dev>
References: <52466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466#issuecomment-448477728
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I need libgit2 in the first line of pkgs/development/pharo/vm/vms.nix since I need it to patch the ELF and for the symlinks.
