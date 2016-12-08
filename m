From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing libunwind.h on darwin
Date: Thu, 08 Dec 2016 17:44:29 +0000
Message-ID: <20977.c265804956@nixpkgs.nixlore.dev>
In-Reply-To: <20977@nixpkgs.nixlore.dev>
References: <20977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20977#issuecomment-265804956
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are `include/*.h.in` files in the output, it currently just copies the files. https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix
