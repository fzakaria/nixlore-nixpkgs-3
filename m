From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowPrio removed from rustBeta and rustUnstable
Date: Mon, 29 Aug 2016 22:37:17 +0000
Message-ID: <18101.c243278899@nixpkgs.nixlore.dev>
In-Reply-To: <18101@nixpkgs.nixlore.dev>
References: <18101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18101#issuecomment-243278899
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-env -i rustc`
installing ‘rustc-1.11.0’
`$ nix-env -iA nixos.rustBeta.rustc`
installing ‘rustc-beta-2016-08-17-g822166b’
`$ nix-env -iA nixos.rustUnstable.rustc`
installing ‘rustc-master-1.13.0-g308824a’

@globin Why does it conflict?
