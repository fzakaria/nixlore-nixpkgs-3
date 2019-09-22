From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sun, 22 Sep 2019 17:58:00 +0000
Message-ID: <68820.c533903167@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#issuecomment-533903167
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could take the vector it pkgs/data/fonts/iosevka/node-packages.json and turn it into a package.json, then you can symlink the node_modules directory

```
ln -s ${nodePackages."yourPackageName"}/lib/node_modules/yourPackageName/node_modules ./node_modules
```
