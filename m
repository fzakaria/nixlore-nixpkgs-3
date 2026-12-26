From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] treewide: use meta.{cmake,pkg}ConfigModules where possible
Date: Sat, 26 Dec 2026 15:55:07 +0000
Message-ID: <607221.c8097125377@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221#issuecomment-8097125377
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a `passthru.tests` attribute that tests these meta attributes? I think you should be able to make `nixpkgs-review` tests these with a few `--package` arguemrnts.
