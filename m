From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Mon, 20 Nov 2017 14:47:39 +0000
Message-ID: <31507.c345717025@nixpkgs.nixlore.dev>
In-Reply-To: <31507@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#issuecomment-345717025
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, that's what I feared very much would happen and it didn't... Until now. I'll see if I can reproduce, this means dependencies fetch is not fully deterministic after all.

On November 20, 2017 5:39:08 PM GMT+03:00, Jean-Philippe Bernardy <notifications@github.com> wrote:
>My build attempt fails with
>
>```
>output path
>‘/nix/store/bwpd405zwcq15zirf8khd6i6gv6lw4ha-tensorflow-build-1.4.0-deps’
>has r:sha256 hash
>‘10k7i61ya33dcy98i0s7r8f1d4s4rwjl5myfyiyr46skjpzydxdv’ when
>‘0sq0a7vsajzqwxgg82xw1q74n7vdq37n9d5z7p0c8gzpmyw7mgc9’ was expected
>```
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/31507#issuecomment-345714379

--
Nikolay.
