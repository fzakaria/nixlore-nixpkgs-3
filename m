From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Sun, 26 Apr 2020 22:54:29 +0000
Message-ID: <86067.c619637605@nixpkgs.nixlore.dev>
In-Reply-To: <86067@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#issuecomment-619637605
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for doing this! I really like how this also makes the prosody module much more composable.

It's now also very easy to define mucs, which can be reused by things like https://github.com/NixOS/nixpkgs/pull/82920.

> Where should I put this?
You might just want to add a `nixos/modules/services/networking/prosody.xml` containing some documentation, as well as the examples you posted in this PR.
