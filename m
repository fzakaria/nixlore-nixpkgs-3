From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: set correct -DCLANG_RESOURCE_DIR
Date: Sun, 11 Aug 2019 20:37:40 +0000
Message-ID: <66488.c520258455@nixpkgs.nixlore.dev>
In-Reply-To: <66488@nixpkgs.nixlore.dev>
References: <66488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66488#issuecomment-520258455
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it by doing
```
$ nix-shell -I nixpkgs=$NIXPKGS -p castxml python37Packages.pygccxml
```
and running all the testcases from issue #66465 
NIXPKGS points to my local clone of nixpkgs git tree.
