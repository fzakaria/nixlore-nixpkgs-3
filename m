From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: Fix output hash
Date: Sat, 03 Sep 2016 16:34:00 +0000
Message-ID: <18092.c244556276@nixpkgs.nixlore.dev>
In-Reply-To: <18092@nixpkgs.nixlore.dev>
References: <18092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18092#issuecomment-244556276
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that'd probably be it then. Just curious, why is this `useChroot` option not true by default? It shouldn't have too much of an effect on performance right?
