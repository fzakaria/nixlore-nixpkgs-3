From: "benmos" <benmos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Mon, 05 May 2014 07:52:13 +0000
Message-ID: <1898.c42165785@nixpkgs.nixlore.dev>
In-Reply-To: <1898@nixpkgs.nixlore.dev>
References: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898#issuecomment-42165785
X-GitHub-Login: benmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another datapoint. I got this same error when following the NixOps introductory examples in the NixOps user guide (on OSX 10.8.5). The above-suggested workaround (in my case changing my NIX_PATH's "nixpkgs" definition to the target of the symlink) worked for me too.
