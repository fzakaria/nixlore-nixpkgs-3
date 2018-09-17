From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.primitive: 0.6.3.0 -> 0.6.4.0
Date: Mon, 17 Sep 2018 05:49:42 +0000
Message-ID: <46759.c421895400@nixpkgs.nixlore.dev>
In-Reply-To: <46759@nixpkgs.nixlore.dev>
References: <46759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46759#issuecomment-421895400
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` should not be edited manually (note the documentation in the beginning of that file).

nixpkgs tracks the latest LTS and `primitive-0.6.4.0` is not yet in it. So until then you need to use `primitive_0_6_4_0`.
