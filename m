From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.12.0 -> 1.13.0
Date: Tue, 26 Mar 2019 18:27:40 +0000
Message-ID: <58387.c476787067@nixpkgs.nixlore.dev>
In-Reply-To: <58387@nixpkgs.nixlore.dev>
References: <58387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58387#issuecomment-476787067
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, #58388 .  I'm happy closing mine in favor of this but should drop `autoreconfHook` and such in order to fix version (try `gpgme-config --version`) which in turn fixes build w/seahorse.
