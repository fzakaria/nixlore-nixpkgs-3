From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Tue, 13 Sep 2016 20:25:17 +0000
Message-ID: <14472.c246812108@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-246812108
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(EDITED) Btw, I've messed around with _mandoc_ (https://github.com/NixOS/nixpkgs/pull/18619) but it's not 100% on feature parity yet. Once upstream releases a version without _sqlite_ as a dependency, someone, possibly myself, will try replacing _man-db_ + _groff_ + _db_ with _mandoc_ on closure size and compile times rational alone much like _Alpine_ and _Void_ already did.

While the man pages turn out fine, the pdf and html outputs erroneous with my test table.

Regardless, keep this all mind if you're planning to do a module. ;)
