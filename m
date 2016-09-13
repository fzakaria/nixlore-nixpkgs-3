From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix darwin build
Date: Tue, 13 Sep 2016 08:08:05 +0000
Message-ID: <18546.c246607013@nixpkgs.nixlore.dev>
In-Reply-To: <18546@nixpkgs.nixlore.dev>
References: <18546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18546#issuecomment-246607013
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think I can clean up the patch by patching this once in `src/crypto/x509/root.go`~~
looks like that's not enough.
