From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman packaging impurities
Date: Wed, 29 Apr 2020 23:28:00 +0000
Message-ID: <86245.c621522133@nixpkgs.nixlore.dev>
In-Reply-To: <86245@nixpkgs.nixlore.dev>
References: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-621522133
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like it to, and it sounds like there is upstream work to make that possible.

On Wed, Apr 29, 2020, at 6:51 PM, zowoq wrote:
>

>> Given podman's rootless container support, I doubly expected `nix-shell -p podman` to give a usable podman.

> Is this expected to work without registry and policy files in `/etc/containers`?

> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-621509179>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLFG6JS7XN53TWGIRRTRPCVOPANCNFSM4MTDJOSQ>.
