From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoPackage: use $out instead of $bin
Date: Tue, 28 Apr 2020 09:39:08 +0000
Message-ID: <85535.c620495613@nixpkgs.nixlore.dev>
In-Reply-To: <85535@nixpkgs.nixlore.dev>
References: <85535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85535#issuecomment-620495613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkdir` in `nixpkgs/pkgs/servers/monitoring/uchiwa/default.nix` needs a `-p`.
