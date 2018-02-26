From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Mon, 26 Feb 2018 21:17:25 +0000
Message-ID: <34893.c368653610@nixpkgs.nixlore.dev>
In-Reply-To: <34893@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#issuecomment-368653610
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like gcc7 broke it? (edit: speculation given timing ^_^)

Build log: https://hydra.nixos.org/build/69887235/nixlog/1

Last successful build: https://hydra.nixos.org/build/69575672

And sure:re issue. Don't have time to look into it currently but hopefully this is just a matter of building with gcc6 not the new default gcc7.
