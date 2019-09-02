From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem starting chromium
Date: Mon, 02 Sep 2019 08:14:47 +0000
Message-ID: <67234.c527049545@nixpkgs.nixlore.dev>
In-Reply-To: <67234@nixpkgs.nixlore.dev>
References: <67234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67234#issuecomment-527049545
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, grep works elsewhere. And even chromium starts, if I copy the wrapper script to my home, modify the `LD_LIBRARY_PATH` line and only then call it.


`nix-store --verify --check-contents` was clean.

I tried within a "clean" bash shell (I usually use zsh so the bash config should be somewhat empty, unless some transient derivation modifies it)
