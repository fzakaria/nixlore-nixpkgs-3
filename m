From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 09 Dec 2026 16:57:54 +0000
Message-ID: <596488.c7559084008@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7559084008
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209165754.zthb0ZA-ngZBBGSEixHgsw9UjKousYI2NSAxTuLkE7E@z>

I did some testing with this build with the suggested changes. Using them along with https://github.com/NixOS/nixpkgs/pull/598316, https://github.com/NixOS/nixpkgs/pull/596152, and some work I’m readying to submit to build DXVK 3.2.1 for ARM64X and update the Darwin DXVK package to `dxvk_3`; I am able to run the FFXIV Evercold Benchmark on aarch64-darwin. Performance isn’t great (score: 6110; average framerate: 35.43; maximum settings at 2560 by 1440 with FSR 1.0 disabled), but it’s never been great on Darwin IME.
