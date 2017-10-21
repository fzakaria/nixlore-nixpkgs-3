From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cask install doesn't install deps already installed by nix
Date: Sat, 21 Oct 2017 15:04:20 +0000
Message-ID: <30567.c338408772@nixpkgs.nixlore.dev>
In-Reply-To: <30567@nixpkgs.nixlore.dev>
References: <30567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30567#issuecomment-338408772
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because buttercup is installed by cask in the project's dir and not by nix.
Maybe buttercup can be installed by nix. I don't know if Cask would find
the script then. But I think it would.

But I'm also not interested to have buttercup as part of my global
environment.

On Sat, 21 Oct 2017, 17:00 vyp, <notifications@github.com> wrote:

> I wondering if maybe fixupPhase for patching shebangs is a better
> solution, and why it doesn't already fix it.
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/30567#issuecomment-338408513>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAcMko8ijamPXiwp0X-08q-NSlwKfBu3ks5sugcDgaJpZM4P-vzT>
> .
>
