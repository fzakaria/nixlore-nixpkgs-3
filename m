From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff fix 404 Error on build 4.0.7-5 to 4.0.7-6
Date: Sun, 14 May 2017 12:33:33 +0000
Message-ID: <25742.c301309333@nixpkgs.nixlore.dev>
In-Reply-To: <25742@nixpkgs.nixlore.dev>
References: <25742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25742#issuecomment-301309333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**libtiff**: the change is actually a security update fixing several CVEs.  I pushed that to staging and release-17.03.  Nitpick: the hash-change commit is useless, as it only changes between base16 and base32 representation of the same hash.

**cvc4**: it would be good to know why the hash has changed.  /cc maintainers: @vbgl, @thoughtpolice.
