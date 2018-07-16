From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Mon, 16 Jul 2018 20:04:17 +0000
Message-ID: <38635.c405364427@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-405364427
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp: almost all people really want to prefer `-A` for nix-env.  You got
> Attribute name: nixpkgs.mkpasswd

so you just `nix-env -iA nixpkgs.mkpasswd`.  I haven't seen `nixos-rebuild` suffering from this, as it uses attributes "inside".
