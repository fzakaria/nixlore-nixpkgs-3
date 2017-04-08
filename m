From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge LLVM 4.0 Darwin stdenv
Date: Sat, 08 Apr 2017 12:10:34 +0000
Message-ID: <24294.c292714073@nixpkgs.nixlore.dev>
In-Reply-To: <24294@nixpkgs.nixlore.dev>
References: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-292714073
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'll look into the bootstrap tools issue. Nix is currently broken
against LLVM 4 but the next 1.11 release will fix it. If that takes too
long to appear I'll apply the patch in our expression but I'd prefer not to
On Sat, Apr 8, 2017 at 05:05 Vladimír Čunát <notifications@github.com>
wrote:

> Now it's in master, but note the two failures in the unstable job
> <http://hydra.nixos.org/build/51317581#tabs-constituents>.
>
> —
> You are receiving this because you modified the open/close state.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-292705409>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP57yDcleNNTmy0N9Vv3WTWzKKnGbks5rt03ZgaJpZM4Mocuu>
> .
>
