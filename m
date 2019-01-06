From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtx: 1.9.1 -> 2.0.0
Date: Sun, 06 Jan 2019 20:30:23 +0000
Message-ID: <53466.c451772184@nixpkgs.nixlore.dev>
In-Reply-To: <53466@nixpkgs.nixlore.dev>
References: <53466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53466#issuecomment-451772184
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the proper patch that removes the git dependency..
BTW has anybody tried to connect to Transmitter via a CAT interface ?
~~It looks like the nix version of WSJTX can read the frequency from the transmitter but cannot set the frequency.~~  This feature works with the Ubuntu version.
(I had tested with my patch with is almost identical and with a Yaesu FT-840. ~~I don't have access to a transmitter at the moment though~~)
WSJTX with CAT and the FT-840 works also.
