From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.genspio: init at 0.0.2 with dependencies
Date: Thu, 20 Aug 2020 07:35:51 +0000
Message-ID: <74820.r471338265@nixpkgs.nixlore.dev>
In-Reply-To: <74820@nixpkgs.nixlore.dev>
References: <74820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74820#pullrequestreview-471338265
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set the `minimumOCamlVersion` of `genspio` to something larger than or equal to "4.03". Thanks.

Indeed, build fails with OCaml 4.02:

> File "src/lib/language.ml", line 51, characters 14-15:
Error: Syntax error
