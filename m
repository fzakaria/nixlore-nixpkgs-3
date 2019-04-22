From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.cryptography: 2.5 -> 2.6.1
Date: Mon, 22 Apr 2019 01:44:57 +0000
Message-ID: <56690.c485300467@nixpkgs.nixlore.dev>
In-Reply-To: <56690@nixpkgs.nixlore.dev>
References: <56690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56690#issuecomment-485300467
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 20 Apr 2019 14:43:16 -0700, Edmund Wu <notifications@github.com> wrote:
>
> Should `openssl` be pointed towards `openssl_1_1`? At least for `sourcehut` to work support for `ed25519` is needed which isn't provided by the default `openssl`.
>

Sounds good to me-- while we're at it,
when can we make this the default?

> ```
>     File "/nix/store/jszvzjmq5nx90dlw8d80hcyfwzzqzj7p-python3.7-cryptography-2.6.1/lib/python3.7/site-packages/cryptography/hazmat/primitives/asymmetric/ed25519.py", line 63, in from_private_bytes
>       _Reasons.UNSUPPORTED_PUBLIC_KEY_ALGORITHM
>   cryptography.exceptions.UnsupportedAlgorithm: ed25519 is not supported by this version of OpenSSL.
> ```
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/56690#pullrequestreview-228891903Non-text part: text/html
