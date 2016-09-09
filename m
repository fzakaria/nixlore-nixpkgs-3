From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml_4_03: init at 4.03.0
Date: Fri, 09 Sep 2016 09:00:24 +0000
Message-ID: <18458.c245858857@nixpkgs.nixlore.dev>
In-Reply-To: <18458@nixpkgs.nixlore.dev>
References: <18458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18458#issuecomment-245858857
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already got a [waiting PR](https://github.com/NixOS/nixpkgs/pull/17147) doing this (and a few other updates) waiting for a review or a merge.

Other than that, the `ocamlbuild` tool was part of the compiler distribution until 4.02, so if we add the 4.03 version, it should be added as a separate package (like in ce90c9027482175d7bc1ff9b51088dc008a9c02c).
