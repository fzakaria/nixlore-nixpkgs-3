From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix standalone python programs
Date: Wed, 26 Aug 2015 12:50:09 +0000
Message-ID: <9423.c134994070@nixpkgs.nixlore.dev>
In-Reply-To: <9423@nixpkgs.nixlore.dev>
References: <9423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9423#issuecomment-134994070
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `nixpkgs` on a debian system. 

With

``` bash
nix-env -iA nixpkgs.qgis 
qgis
```

I'm getting the [error](https://github.com/NixOS/nixpkgs/pull/9423#issuecomment-134506156) listed above. 

Though

``` bash
nix-shell -p python qgis
 qgis
```

works.
