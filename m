From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 19:30:37 +0000
Message-ID: <487497.c3862210367@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3862210367
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206193037.WrS3giQFnvN3V5MLbOzSHZ5oM37MRP2G8fUhTZ2L-rU@z>

> One idea we did not try: depend on a minimal systemd, but actually copy the libraries and patchelf them to refer to $out, rather than the cryptsetup that version of systemd used to bootstrap.

This was my original version, though it has since been modified into its present form.
