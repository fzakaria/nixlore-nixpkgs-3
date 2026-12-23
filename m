From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dawarich before 1.26.0 Insecure Deserialization via Oj Object Mode in Data Import
Date: Wed, 23 Dec 2026 15:18:30 +0000
Message-ID: <606489.c7997932713@nixpkgs.nixlore.dev>
In-Reply-To: <606489@nixpkgs.nixlore.dev>
References: <606489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606489#issuecomment-7997932713
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223151830.zyIkO6W-RRiM2xaIciytjDm-NwqKZ7IFjWTIrfFXKJU@z>

I swear, nothing in the 1.26.0 release notes suggests there was a security fix.

Thankfully this seems like an easy backport for 26.11. ~~I probably don't care about 26.05 by now and I'll just mark it as vulnerable.~~ Patch also applies cleanly to the version in 26.05, so why not.
