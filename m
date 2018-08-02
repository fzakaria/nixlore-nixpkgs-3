From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing licenses
Date: Thu, 02 Aug 2018 14:35:22 +0000
Message-ID: <43716.c409948657@nixpkgs.nixlore.dev>
In-Reply-To: <43716@nixpkgs.nixlore.dev>
References: <43716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-409948657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still find it a bit strange we add the license info to the derivation instead of the source. If one modifies the derivation to compile statically, then quite likely the license may be invalid for the produced store path.
