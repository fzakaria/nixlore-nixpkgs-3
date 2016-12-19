From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Mon, 19 Dec 2016 22:45:16 +0000
Message-ID: <21273.c268100851@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-268100851
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I probably set that as well, and I'm guessing it was unneeded (it
shouldn't be needed if the `ino` renumbering deals with hardlinks).

I think this might have been a squashed commit.

On Mon, Dec 19, 2016 at 11:31 PM, Joachim F. <notifications@github.com>
wrote:

> @alexanderkjeldaas <https://github.com/alexanderkjeldaas> the original
> commit message said "Do not set nlink when cleaning cpio archives", I
> assumed it referred to the nlink field.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-268098063>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAUtqQEKztz2HouPv90zRLvfaCPgq0bUks5rJwXbgaJpZM4LQQUM>
> .
>
