From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Wed, 04 Sep 2019 07:15:21 +0000
Message-ID: <68014.c527774960@nixpkgs.nixlore.dev>
In-Reply-To: <68014@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#issuecomment-527774960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
undefined variable 'alexarice' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-2-shlevy.ewr1.nix.ci/pkgs/development/libraries/mkldnn/default.nix:35:21
```
you need to add yourself as a maintainer see https://github.com/NixOS/nixpkgs/commit/c3c8f17439bc3aa4313c1137f99c3160b60825c4#diff-498fa90aaf17420b9719f0b04e1c3d08 for an example

your commit history should look like:
```
maintainers: add alexarice
mkldnn: init at 1.0.2
```
