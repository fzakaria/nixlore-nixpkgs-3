From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to add Darwin support for QGIS
Date: Sat, 02 Nov 2019 12:24:07 +0000
Message-ID: <71398.c549039038@nixpkgs.nixlore.dev>
In-Reply-To: <71398@nixpkgs.nixlore.dev>
References: <71398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71398#issuecomment-549039038
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these headers are part of the QtGui framework I think `-framework QtGui` might be missing from CFLAGS of the build scripts.
