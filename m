From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xoj mime-type does not get installed, when installing xournal via nix-env.
Date: Fri, 20 Dec 2019 10:49:07 +0000
Message-ID: <31328.c567882703@nixpkgs.nixlore.dev>
In-Reply-To: <31328@nixpkgs.nixlore.dev>
References: <31328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31328#issuecomment-567882703
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want for this to work with regular `nix-env` (without home-manager or any other declarative env approach), you may add some hacks https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-567880990
