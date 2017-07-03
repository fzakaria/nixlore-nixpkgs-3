From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.protobuf3_2 build is failing
Date: Mon, 03 Jul 2017 15:38:06 +0000
Message-ID: <27016.c312677848@nixpkgs.nixlore.dev>
In-Reply-To: <27016@nixpkgs.nixlore.dev>
References: <27016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27016#issuecomment-312677848
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really seems to happen only on my computer. I have to figure why nix is trying to build it instead of pulling the package from the binary cache.
