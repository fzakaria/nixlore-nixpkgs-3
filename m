From: "janaakhterov" <janaakhterov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Wed, 22 May 2019 20:19:31 +0000
Message-ID: <61724.c494955714@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494955714
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonnyHaystack The file I edited was not in my home directory. Here is the full file path:
`/nix/store/a9lvdqpdndvx0dw12vlgswcbwbcbfl5m-nixpkgs-19.09pre178895.9ebc6ad944c/nixpkgs/pkgs/applications/misc/polybar` Not sure if it matters if you edit this one or the one inside your home directory, but for me `nix-env -i polybar` installed completely updating the file in `nix/store`.
