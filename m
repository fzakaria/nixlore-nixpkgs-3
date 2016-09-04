From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: cabal2nix: cannot create environment with a newer version of `brick`
Date: Sun, 04 Sep 2016 20:56:28 +0000
Message-ID: <18240.c244628243@nixpkgs.nixlore.dev>
In-Reply-To: <18240@nixpkgs.nixlore.dev>
References: <18240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18240#issuecomment-244628243
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it looks like I missed this discussion: http://lists.science.uu.nl/pipermail/nix-dev/2016-June/020642.html . So basically all haskellPackages are tracking the LTS release, which is why it's not using the latest "brick" package. Closing for now as this is the intended behavior.
