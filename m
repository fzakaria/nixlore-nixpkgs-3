From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation: native derivations and `stdenv.cross`
Date: Sun, 26 Aug 2018 20:24:01 +0000
Message-ID: <14965.c416068818@nixpkgs.nixlore.dev>
In-Reply-To: <14965@nixpkgs.nixlore.dev>
References: <14965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14965#issuecomment-416068818
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll keep `stdenv.is*`. It is now defined with the host platform, which is a sane default. https://github.com/NixOS/nixpkgs/issues/27069 tracks these sorts of things more broadly, and with more precision as the issue is postdates my overhauls.
