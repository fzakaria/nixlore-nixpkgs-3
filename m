From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing haskellPackages.yst fails
Date: Sat, 23 Sep 2017 07:17:05 +0000
Message-ID: <29552.c331616587@nixpkgs.nixlore.dev>
In-Reply-To: <29552@nixpkgs.nixlore.dev>
References: <29552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29552#issuecomment-331616587
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for linking it. I still have trouble installing the new version though. The nix derivation includes the latest aeson while it should require an older one (also present in nixpkgs under a different name).
