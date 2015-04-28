From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 14:15:05 +0000
Message-ID: <7611.c97077380@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97077380
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vu3rdd, this is not what I need. Please configure your system with bash completion enabled, run `nixos-rebuild switch`, and then run `nix-env -p hello` and paste the output from that last command only.
