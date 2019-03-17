From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly search for latest successful hydra build snapshot for a package?
Date: Sun, 17 Mar 2019 23:25:29 +0000
Message-ID: <54924.c473726288@nixpkgs.nixlore.dev>
In-Reply-To: <54924@nixpkgs.nixlore.dev>
References: <54924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54924#issuecomment-473726288
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this is what you search for:

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskellPackages.brittany.x86_64-linux/latest

Just replace `haskellPackages.brittany` with any other attribute to get latest Hydra build.
