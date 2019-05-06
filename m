From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: harden service config, settings from arch
Date: Mon, 06 May 2019 05:52:40 +0000
Message-ID: <61032.c489507094@nixpkgs.nixlore.dev>
In-Reply-To: <61032@nixpkgs.nixlore.dev>
References: <61032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61032#issuecomment-489507094
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default we build `rng-tools` without NIST beacon support but there is a switch to enable it.
Still this is a good addition to the service module. It just need to be tested to check it can still see and use all available sources (hwrng, RDRAND, jitterentropy, ...)
