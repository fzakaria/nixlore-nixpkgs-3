From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-4: small improvements on Darwin and elsewhere
Date: Sat, 18 Mar 2017 19:00:29 +0000
Message-ID: <24014.c287567172@nixpkgs.nixlore.dev>
In-Reply-To: <24014@nixpkgs.nixlore.dev>
References: <24014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24014#issuecomment-287567172
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* LLVM 4 as default Darwin stdenv :+1: 
* In my research branch I've nuked the same to reduce runtime deps on python and libxml2 (c-index-test).  I think you gave me the idea O:).
* Probably should move `$out/share/scan-view` as well? Contains various python scripts....
