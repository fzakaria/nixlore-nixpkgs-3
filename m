From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Wed, 03 Oct 2018 17:35:04 +0000
Message-ID: <47542.c426727505@nixpkgs.nixlore.dev>
In-Reply-To: <47542@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#issuecomment-426727505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should backport `gcc-arm-embedded = gcc-arm-embedded-7;` since it is already late.
It should be ok to backport it as a new package. In that case open a new pull request targeting release-18.09 branch.
