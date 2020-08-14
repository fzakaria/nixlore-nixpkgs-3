From: "pickfire" <pickfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Fri, 14 Aug 2020 16:46:56 +0000
Message-ID: <85823.c674163853@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-674163853
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be better if nix bundled with full locale, not just `C`? I believe the size does increase but nix already uses a lot of disk space already (from what I heard), so it probably won't change much adding all the other locales.
