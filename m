From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Wed, 29 Jul 2020 12:53:43 +0000
Message-ID: <75800.c665645921@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-665645921
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further I really would love to see 802.1x support, otherwise some networks would be missing in my configuration

As described in the PR, big :-1:. I consider 802.1x credentials to be **extremely** sensitive so they must not be in a world-readable store.

> Usually the profile would have a name like Domestic Hacking WG.psk and doesn't need the encoding

Good catch! Spaces are indeed alloewd in the filenames. Will fix this.
