From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Mon, 21 Mar 2016 22:57:01 +0000
Message-ID: <14000.c199524734@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199524734
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the split of stdenv seems to have cause issues with `stdenv_32bits`, when used in overriden packages, as well as the split of `stdenvOverrides` and `customOverrides`.  I am investigating the `drv` files differences to see from where this issue comes from. (wish nix-store would output diff-able results)
