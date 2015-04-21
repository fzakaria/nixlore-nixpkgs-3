From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'nix-env -qP' returns numbers instead of package attr names
Date: Tue, 21 Apr 2015 18:42:51 +0000
Message-ID: <7497.c94900267@nixpkgs.nixlore.dev>
In-Reply-To: <7497@nixpkgs.nixlore.dev>
References: <7497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7497#issuecomment-94900267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, the information has been lost (isn't stored). Also, it isn't stored from which expressions the package came. And you don't need to know how a package was evaluated  to be able to install it, e.g. `nix-env -i /nix/store/something` and that might come just by using `nix-copy-closure` on some path...
