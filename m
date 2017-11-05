From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchipfs: draft
Date: Sun, 05 Nov 2017 20:17:08 +0000
Message-ID: <18296.c342001845@nixpkgs.nixlore.dev>
In-Reply-To: <18296@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296#issuecomment-342001845
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @veprbl

Could this perhaps use something like `ipget` (introduced in https://github.com/NixOS/nixpkgs/pull/30704) instead of depending on a server running on localhost?

/cc @7c6f434c 

It looks like the change to the `hello` package was also applied, but I don't think that was desired (per comments above).
