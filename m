From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difference between python3Packages & python37Packages
Date: Fri, 15 Mar 2019 09:28:50 +0000
Message-ID: <57654.c473216666@nixpkgs.nixlore.dev>
In-Reply-To: <57654@nixpkgs.nixlore.dev>
References: <57654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57654#issuecomment-473216666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the only difference is that everything using `recurseIntoAttrs` will be shown by `nix-env -qa` and built by Hydra. For you, specifying `python3Packages.somepkg` versus `python37Packages.somepkg` won't make any difference until we update our default Python 3 version.
