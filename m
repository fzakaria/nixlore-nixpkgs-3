From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add deprecation notice for Perl VM tests
Date: Mon, 10 Feb 2020 00:17:48 +0000
Message-ID: <79335.c583912365@nixpkgs.nixlore.dev>
In-Reply-To: <79335@nixpkgs.nixlore.dev>
References: <79335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79335#issuecomment-583912365
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does update `nixosTest` to use the python driver, and you can't use the nixpkgs function to access the perl one anymore. @flokli noted in IRC that he didn't think that would be problematic.
