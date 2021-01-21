From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 21 Jan 2021 12:51:58 +0000
Message-ID: <76484.c764622416@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-764622416
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of variants, doesn't PGO make FF non-reproducible? If so, I think there should be a separate `firefox-pgo` package with a note in its description.

Not a problem here, as profiling is done outside of Nixpkgs and the results of the profiling are provided as a static input.
