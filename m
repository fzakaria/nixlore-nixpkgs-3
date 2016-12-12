From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.stdenv: remove openssl
Date: Mon, 12 Dec 2016 19:59:33 +0000
Message-ID: <21101.c266535892@nixpkgs.nixlore.dev>
In-Reply-To: <21101@nixpkgs.nixlore.dev>
References: <21101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21101#issuecomment-266535892
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because it's nice for us to not have a bunch of different versions
of things floating around. If we need to apply a patch or fix to OpenSSL,
people might be surprised that CMake isn't using them because it bundles
its own
On Mon, Dec 12, 2016 at 14:58 Daiderd Jordan <notifications@github.com>
wrote:

> I think the main thing that brings in a lot of stuff is cmake, I'm not
> sure why it uses --system-libs.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21101#issuecomment-266535504>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP-k2NZU__n9BhCoPFyN3BqHanwAAks5rHadSgaJpZM4LKpZr>
> .
>
