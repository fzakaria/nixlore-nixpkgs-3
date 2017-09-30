From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoinarmory segfaults in nixos-unstable
Date: Sat, 30 Sep 2017 21:45:00 +0000
Message-ID: <29956.c333338017@nixpkgs.nixlore.dev>
In-Reply-To: <29956@nixpkgs.nixlore.dev>
References: <29956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29956#issuecomment-333338017
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both that SIGSEGV at the very beginning, and `ldd` failure, and SIGILL would suggest a linking error to me. You shouldn’t need to use `patchelf` on programs cleanly built from source. Hmm.
