From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move nix upgrading instruction to nixpkgs manual
Date: Fri, 01 Jul 2016 08:57:01 +0000
Message-ID: <16634.c229894422@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634#issuecomment-229894422
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems automatically using a new nix to do nixos-rebuild was added in 2014, if you follow the git log for `nixos/modules/installer/tools/nixos-rebuild.sh`. There have been some changes along the way, the last was just before the NixOS 16.03 release. Hopefully upgrades from (very) old installations will simply Just Work from now on :-D
