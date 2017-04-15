From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Sat, 15 Apr 2017 13:43:35 +0000
Message-ID: <24115.c294294187@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-294294187
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only builds needed by fetchFromGitHub itself (i.e., stdenv) would happen
during eval here, but yes, worth being careful about :)
On Sat, Apr 15, 2017 at 09:41 Domen Kožar <notifications@github.com> wrote:

> Recursive Nix has a lot of downsides, for example builds happen during
> evaluation. It's a good compromise though :)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-294294093>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPzau5t5Lvmk0lwvdY_nDXWW6yZ4xks5rwMkSgaJpZM4MiKVF>
> .
>
