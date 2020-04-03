From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Fri, 03 Apr 2020 07:38:18 +0000
Message-ID: <83049.c608280427@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-608280427
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well _Ideally_, the same way builds for x86_64 should be monitored for success or failure, aarch64 builds should be as well. There's this interesting project: https://github.com/makefu/hydra-check which you can use to get links to the builds of packages according to attribute path.

I'd advise to tackle down why Firefox for aarch (specifically) is not built on Hydra. What's interesting, is that I couldn't even find the build for it [here](https://hydra.nixos.org/eval/1579531?filter=firefox&compare=1579280&full=#tabs-unfinished) and with `hydra-check` as well. Perhaps @eelco & @andir would have an opinion.

BTW did you try `firefox-bin`?
