From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge LLVM 4.0 Darwin stdenv
Date: Sat, 08 Apr 2017 14:54:09 +0000
Message-ID: <24294.c292723008@nixpkgs.nixlore.dev>
In-Reply-To: <24294@nixpkgs.nixlore.dev>
References: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-292723008
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat figured out the `stdenvBootstrapTools` issue, just running a (long) test build and will push a fix later. Do you think I should just apply an ad-hoc fix to Nix?
