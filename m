From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Sat, 26 Dec 2026 19:34:22 +0000
Message-ID: <607676.c8101506881@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676#issuecomment-8101506881
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226193422.9EGTeIfp1Bk57bNihr-dwJhPWkCVDDSkXuzJ_hMW7V8@z>

None of the remaining failures seem to be related to this update.

- `keeper-commander`, `cai`, `lasuite-docs`, `sideband`: seems to be broken due to metadata errors or somesuch
- `opendisplay`: existing errors I think, `tone must be a number from 0.0 to 1.0, got 'auto'`
- `pacu` broken by `sqlalchemy` and `sqlalchemy-utils` mismatching versions
- `inventree`, `sendspin`, `scantpaper`: import errors
- `drf-standardized-errors`: `ImportError`, due to `flit` build dep being too new
- `vastai`: already broken, `pycryptodome<4.0,>=3.20 not satisfied by version 4.6.0
