From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Fri, 24 Feb 2017 07:23:49 +0000
Message-ID: <23122.c282222881@nixpkgs.nixlore.dev>
In-Reply-To: <23122@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#issuecomment-282222881
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My builds both passed.

I don't think switching the `go` attribute to 1.8 will have a big impact, but it should probably match with the version that's used by `buildGoPackage` to avoid confusion.
