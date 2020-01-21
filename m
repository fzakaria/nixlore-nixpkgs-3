From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate fails with anyhow crate
Date: Tue, 21 Jan 2020 12:24:17 +0000
Message-ID: <74071.c576658190@nixpkgs.nixlore.dev>
In-Reply-To: <74071@nixpkgs.nixlore.dev>
References: <74071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74071#issuecomment-576658190
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really seems smells like we should remove the overlaying code. `OUT_DIR` should be all that is required after the build.rs script has been run. I'll give this a spin in a bit.
