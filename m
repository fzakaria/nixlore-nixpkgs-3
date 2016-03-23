From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens-4.12.3 broken using ghc-7.10.3
Date: Wed, 23 Mar 2016 18:00:28 +0000
Message-ID: <14162.c200467781@nixpkgs.nixlore.dev>
In-Reply-To: <14162@nixpkgs.nixlore.dev>
References: <14162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14162#issuecomment-200467781
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean, that incompatibilities with specific package sets are not to be addressed when discovered?

They are addressed when the issue is caused by _Nix_. If the upstream package is broken in some way, however, then you'll have to talk to the package's author -- not to us.
