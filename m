From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc cross-compilation and ghc-musl: notes, issues encountered, progress
Date: Tue, 08 May 2018 15:49:13 +0000
Message-ID: <37522.c387449771@nixpkgs.nixlore.dev>
In-Reply-To: <37522@nixpkgs.nixlore.dev>
References: <37522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37522#issuecomment-387449771
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect so, although I think there's some packaging/build options that are used for generating a bootstrap GHC.  FWIW various musl-based distributions have bootstrap GHC's we may want to use as a starting point (assuming such things are more or less usable elsewhere) --modulo concerns about "trusting trust".

But yes the idea was to explore generating a bootstrap GHC from a cross build, although perhaps upstream can comment on how this is usually done.
