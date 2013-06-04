From: "civodul" <civodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 10:19:22 +0000
Message-ID: <586.c18900493@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18900493
X-GitHub-Login: civodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vladimír Čunát notifications@github.com skribis:

> @civodul (if that's Ludovic, the nicks sometimes confuse me): why does this work on non-NixOS as well? I would think it also returns "/run/current-system/sw/bin:/bin:/usr/bin" as usually glibc on linux nix is pure, or not?

It works on non-NixOS because it lists /bin and /usr/bin.

Ludo’.
