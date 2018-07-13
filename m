From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Fri, 13 Jul 2018 10:00:34 +0000
Message-ID: <40355.c404787546@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-404787546
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh great! Thanks. Perhaps we should just add that line in the container
code.

On Thu, Jul 12, 2018, 11:51 goibhniu <notifications@github.com> wrote:

> You can work around this for now by remounting /nix/var/nix/db as
> read/write within the container:
> mount -o remount,rw /nix/var/nix/db
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-404456799>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWoykF85d4gE2TC_68QCRV5s3G3S-Vks5uFxwGgaJpZM4T7kQ5>
> .
>
