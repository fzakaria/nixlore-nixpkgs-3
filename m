From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 11:24:23 +0000
Message-ID: <16017.c224867697@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224867697
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm thx! Travis is green on my fork https://travis-ci.org/kamilchm/nixpkgs/builds/136399564 and we're back with strange `consul-ui` problem on travis:

```
sh: /run/user/1001/nix-build-consul-ui-0.6.4.drv-0/consul-v0.6.4-src/ui/scripts/dist.sh: Permission denied
```
