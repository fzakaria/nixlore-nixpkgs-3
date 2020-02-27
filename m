From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 27 Feb 2020 07:33:12 +0000
Message-ID: <70910.c591825491@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-591825491
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, is there some workaround for applications?

The PR that @mjlbach referenced would be of high use to the scientific community. Deeplabcut has been used in dozens or more high profile papers, and popularity is only increasing. 

Unfortunately the package is a PITA to install and neither conda nor docker are fully functional due to various restrictions. Nix would really shine here, and it’s a gateway to growing nix datascience community.

TF1 vs TF2 is more analogous to Python 2 vs Python 3 than a typical package update. There’s a huge ecosystem dependent on tf1 that is not switching in the foreseeable future.
