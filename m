From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Tue, 13 Sep 2016 08:45:38 +0000
Message-ID: <18209.c246615741@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246615741
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the final outstanding issues:
- dozen tests fail, see the list at the top (including mumble)
- lttng modules fail on chromiumos kernel (we should probably just mark that as broken)
- ~~fstar needs a maintainer decision based on upstream feedback at https://github.com/FStarLang/FStar/issues/676~~

Following are being worked on:
- amdappsdkFull is being worked on @offlinehacker 
- go-repo-root is being worked on @dezgeg 
- mysqlWorkbench is being worked on by Karn
- virtualbox https://github.com/NixOS/nixpkgs/pull/18540
