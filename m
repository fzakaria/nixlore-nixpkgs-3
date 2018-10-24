From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.5.1 -> 1.6.0
Date: Wed, 24 Oct 2018 08:56:25 +0000
Message-ID: <48900.c432572779@nixpkgs.nixlore.dev>
In-Reply-To: <48900@nixpkgs.nixlore.dev>
References: <48900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48900#issuecomment-432572779
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM except for the man page, which still reports version 1.5.1:

https://github.com/trailofbits/twa/blob/484e0ac214a88327aaab6b16065a0139b980190e/twa.1#L1

The binaries behave as expected, and it's clear to see that the 1.6 features are included.
