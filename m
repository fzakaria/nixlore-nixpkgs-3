From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Wed, 18 Jul 2018 02:54:52 +0000
Message-ID: <31551.c405792733@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-405792733
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer orivej and I were talking about adding the CUDNN license on the nvidia site, [but decided against it in favor of the license on the Dockerfile repo the source url is from.
](https://github.com/NixOS/nixpkgs/pull/31551#discussion_r162788062)
[Some debian maintainers were unsure of the redist status](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=862524), so I'll probably leave it as unfree. 
Would there be a way to have Hydra build+cache `tensorflowWithCuda` with it set as such?
