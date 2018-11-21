From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoconf 2.69 doesn't cross compile
Date: Wed, 21 Nov 2018 09:47:08 +0000
Message-ID: <50872.c440601060@nixpkgs.nixlore.dev>
In-Reply-To: <50872@nixpkgs.nixlore.dev>
References: <50872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50872#issuecomment-440601060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: I find it likely that you do _not_ want to cross-compile autoconf, i.e. that some your derivation has it (transitively) in *non*-native input by mistake.
