From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 21 Jan 2021 12:44:08 +0000
Message-ID: <76484.c764618235@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-764618235
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PGO on Darwin is not possible for now. Not that was something possible in the first place since performing LTO on Darwin is apparently broken (in nixpkgs).

Not possible anyways because you cannot even build Nixpkgs' regular FF on Darwin currently. (Not even `firefox-bin`.)

Speaking of variants, doesn't PGO make FF non-reproducible? If so, I think there should be a separate `firefox-pgo` package with a note in its description.
