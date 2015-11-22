From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: argh: disable tests on darwin
Date: Sun, 22 Nov 2015 11:09:31 +0000
Message-ID: <10569.c158746492@nixpkgs.nixlore.dev>
In-Reply-To: <10569@nixpkgs.nixlore.dev>
References: <10569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10569#issuecomment-158746492
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Thanks for pointing that out.

Let's put this on hold. Darwin sandbox has issues, which prevent test from setting locales. This probably gets fixed, once the on-going fixes for Darwin sandox are completed.
