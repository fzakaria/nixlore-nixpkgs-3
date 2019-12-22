From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 22 Dec 2019 17:10:13 +0000
Message-ID: <62314.c568283130@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-568283130
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one derivation is flaky when building in parallel, setting `enableParallelBuilding = false` would be the right way.

Can you do that and rebase on top of latest staging?

As `langAda` doesn't default to true, and it mostly builds too, it'd probably be beneficial to have this in nixpkgs.
