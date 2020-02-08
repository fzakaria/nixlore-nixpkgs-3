From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 08 Feb 2020 10:31:33 +0000
Message-ID: <78482.c583724164@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583724164
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look through my build output and I believe I don't have any substitution warnings (@ggreif the ones you mention are Darwin only, I opened a PR that should fix it).
I also checked the tests we remove for some options and believe they should still be removed.
It seems to be fully functional (at least on 64bit NixOS) to me, I tested building chromium with clang_10 (you need the updated version 80 in master) and couldn't find any problems.
