From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Sun, 09 Mar 2014 12:29:40 +0000
Message-ID: <1898.c37125842@nixpkgs.nixlore.dev>
In-Reply-To: <1898@nixpkgs.nixlore.dev>
References: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898#issuecomment-37125842
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat that's it! It fails if you use a symlink to nixpkgs (regardless of where that is). I've updated the issue title to reflect this.
