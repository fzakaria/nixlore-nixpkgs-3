From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools needs to be updated
Date: Wed, 04 Jul 2018 01:59:20 +0000
Message-ID: <32782.c402340725@nixpkgs.nixlore.dev>
In-Reply-To: <32782@nixpkgs.nixlore.dev>
References: <32782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32782#issuecomment-402340725
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're doing this we should probably merge https://github.com/NixOS/nixpkgs/pull/36383 first, to avoid increasing bootstrap tarball size.

----

Looks like last update to boostrap URL's, other than adding boostrap tarballs for musl-native building, was here: 28f87e414186e2f16a094ac354dfe079965e8fe5 -- April 14th 2017.  Since this is well before this issue was created, it does appear this is still an issue.
