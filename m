From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elm 0.17.1 doesn't build
Date: Mon, 01 Aug 2016 17:26:20 +0000
Message-ID: <17424.c236648146@nixpkgs.nixlore.dev>
In-Reply-To: <17424@nixpkgs.nixlore.dev>
References: <17424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17424#issuecomment-236648146
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/elm-lang/elm-compiler/pull/1431. elm 0.17.1 is broken against aeson-pretty 0.8.

Bulids for me locally by locking the upstream `aeson-pretty` dependency to `aeson-pretty_0_7_2` within both elm-package and elm-compiler; however I'm not submitting a PR for that as this was fixed upstream and we're just waiting for a new elm release to drop.
