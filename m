From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to pass crossSystem as an argument to nix-build
Date: Wed, 26 Apr 2017 07:47:04 +0000
Message-ID: <25215.c297273801@nixpkgs.nixlore.dev>
In-Reply-To: <25215@nixpkgs.nixlore.dev>
References: <25215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25215#issuecomment-297273801
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One improvement would be to error out when arguments are ignored in this
manner.

On Wed, 26 Apr 2017, 3:28 am Matthew Justin Bauer, <notifications@github.com>
wrote:

> Interesting... 281e690
> <https://github.com/NixOS/nixpkgs/commit/281e690be6832f46f28dd8f22c7f2e6119ea44b4>
> is a temporary fix for that but I wonder if there is an open issue for this
> in Nix? At the very least it needs to be mentioned in documentation. I
> peaked around in Nix internals before giving up. But the bad logic is
> probably right here:
> https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L1110
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/25215#issuecomment-297219539>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA0U3NHhc02SXi-K8AwEq51vBBR3zLdPks5rzquwgaJpZM4NH8li>
> .
>
