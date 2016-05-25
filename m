From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.fonts.fontdir: use runCommand instead of builderDefs
Date: Wed, 25 May 2016 18:51:28 +0000
Message-ID: <15668.c221670939@nixpkgs.nixlore.dev>
In-Reply-To: <15668@nixpkgs.nixlore.dev>
References: <15668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15668#issuecomment-221670939
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fixed version, which I think _is_ equivalent to the original (unlike the initial version of this patch). I'll verify that it indeed generates what looks like a sensible font directory & merge if nobody objects.
