From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity in boost build
Date: Wed, 07 Dec 2016 16:46:12 +0000
Message-ID: <20976.c265500871@nixpkgs.nixlore.dev>
In-Reply-To: <20976@nixpkgs.nixlore.dev>
References: <20976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20976#issuecomment-265500871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such impurities are certainly better removed. On the other hand, I strongly recommend to use [sandboxing](http://nixos.org/nix/manual/#conf-build-sandbox-paths), especially on non-NixOS systems that want to do more building from source.
