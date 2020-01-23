From: "riannucci" <riannucci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 23 Jan 2020 01:17:31 +0000
Message-ID: <78341.c577461691@nixpkgs.nixlore.dev>
In-Reply-To: <78341@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#issuecomment-577461691
X-GitHub-Login: riannucci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what I'm doing, but the dependency on enchant-2 looks smaller than enchant-1:

```
$ nix path-info -S /nix/store/24pfl0nknq9a8y68gm0a10gsl2di951z-enchant-2.2.5.tar.gz.drv \ 
   /nix/store/rkvkcl1gwpiw7dslv7kfrqb4pms6mizh-enchant-1.6.1.drv
/nix/store/24pfl0nknq9a8y68gm0a10gsl2di951z-enchant-2.2.5.tar.gz.drv	    1488280
/nix/store/rkvkcl1gwpiw7dslv7kfrqb4pms6mizh-enchant-1.6.1.drv       	    2493448
```
