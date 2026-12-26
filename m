From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] treewide: use meta.{cmake,pkg}ConfigModules where possible
Date: Sat, 26 Dec 2026 16:36:33 +0000
Message-ID: <607221.c8097954168@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221#issuecomment-8097954168
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a `passthru.tests` attribute that tests these meta attributes? I think you should be able to make `nixpkgs-review` tests these with a few `--package` arguemrnts.

Yeah, they all have their canonically named `passthru.tests.{pkg,cmake}-config` tests.
All the tests pass, as expected, but I did find that I'd used a wrong package name in a commit message, so that's fixed up.
