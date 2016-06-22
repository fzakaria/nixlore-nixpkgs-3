From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 22 Jun 2016 12:44:58 +0000
Message-ID: <16391.c227731488@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227731488
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik that's because we are using a snapshot of the up-to-date TeX Live tree, where only the latest packages are available. I don't believe it's NixOS fault, perhaps we need to contact with upstream developers, so that they maintain version numbers in their packaging.

See also what @vcunat wrote above:

> That hash error was likely due to some transient network error, if it disappeared (or some mirrors serve a newer version of that file already).
