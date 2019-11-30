From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.9.4 -> 1.9.5
Date: Sat, 30 Nov 2019 14:52:58 +0000
Message-ID: <74676.c559978070@nixpkgs.nixlore.dev>
In-Reply-To: <74676@nixpkgs.nixlore.dev>
References: <74676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74676#issuecomment-559978070
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes [CVE-2019-18934](https://nlnetlabs.nl/downloads/unbound/CVE-2019-18934.txt).

The CVE fix (at least) should probably be backported to `release-19.09` (https://nlnetlabs.nl/downloads/unbound/patch_cve_2019-18934.diff)
