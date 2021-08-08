From: "freemagma" <freemagma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing with java applications does not work (cups)
Date: Sun, 08 Aug 2021 02:55:37 +0000
Message-ID: <17876.c894734792@nixpkgs.nixlore.dev>
In-Reply-To: <17876@nixpkgs.nixlore.dev>
References: <17876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17876#issuecomment-894734792
X-GitHub-Login: freemagma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately none of those work either (specifically, I tried `zulu`, `zulu8`, `adoptopenjdk-bin`, and `graalvm11-ce`, all both with and without manually adding `cups.out` to the `LD_LIBRARY_PATH`).
