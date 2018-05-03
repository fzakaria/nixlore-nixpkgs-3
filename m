From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 21:17:07 +0000
Message-ID: <39927.c386439365@nixpkgs.nixlore.dev>
In-Reply-To: <39927@nixpkgs.nixlore.dev>
References: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927#issuecomment-386439365
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add that sometimes upstream is no longer maintained-- in which case I think local patches is usually the best choice.

It might make sense to keep them separately so as to not bloat the nixpkgs tree (and making channel updates slower).

Are patches made available on the hashed mirror like source tarballs?
