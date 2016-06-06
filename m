From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 06 Jun 2016 12:07:21 +0000
Message-ID: <16017.c223940543@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-223940543
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strange thing happens on travis:

```
unpacking source archive /nix/store/mjyfcvkr9dw9in717ya5r4va30nyz9h4-consul-v0.6.4-src
source root is consul-v0.6.4-src
patching sources
patching script interpreter paths in ./ui/scripts/dist.sh
./ui/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p7cn4rd7rkc4x0g3354aj5ynh90pfcv2-bash-4.3-p42/bin/bash "
configuring
no configure script, doing nothing
building
/run/user/1001/nix-build-consul-ui-0.6.4.drv-0/consul-v0.6.4-src/ui /run/user/1001/nix-build-consul-ui-0.6.4.drv-0/consul-v0.6.4-src
sh: /run/user/1001/nix-build-consul-ui-0.6.4.drv-0/consul-v0.6.4-src/ui/scripts/dist.sh: Permission denied
```

I can't reproduce it on my machine :/
What could be wrong?
