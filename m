From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Mon, 09 Dec 2019 10:47:17 +0000
Message-ID: <73720.c563176688@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#issuecomment-563176688
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggPeti we'd merge the package (even that it is unmaintained), but can you move the test into ` pkgs/tools/misc/pgsidekick` directory? We haven't yet created guides on how to do package testing, and even if we will have ones, the test for a package should live closer to package itself.
