From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update strings.nix
Date: Sun, 08 Nov 2015 07:32:56 +0000
Message-ID: <10877.c154782117@nixpkgs.nixlore.dev>
In-Reply-To: <10877@nixpkgs.nixlore.dev>
References: <10877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10877#issuecomment-154782117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm fairly certain it's intentional, and after this PR it surely wouldn't make any sense. _String contexts_ are a rather tricky thing, as they certainly aren't common in other languages and we probably don't document them https://github.com/NixOS/nix/issues/280. However, one almost never needs to know about them, especially after https://github.com/NixOS/nixpkgs/pull/2883.
