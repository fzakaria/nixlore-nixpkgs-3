From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Tue, 01 Aug 2017 16:36:16 +0000
Message-ID: <27790.c319425825@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319425825
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this expression worked for you?

I don't understand what you mean by not being able to run qt applications
from the nix store.

On 2 Aug 2017 2:31 AM, "Frederik Rietdijk" <notifications@github.com> wrote:

> @CMCDragonkai <https://github.com/cmcdragonkai> Qt applications cannot be
> run from the store anymore, but need to be installed to a profile or ran
> from a nix-shell. Testing it from a profile (e.g. nix-env -iA
> masterpdfeditor) is the right approach. I quickly installed and ran it.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319424513>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAnHHR0QT689U9WCFtYoYIryKWGPcyQgks5sT1LYgaJpZM4On-Ey>
> .
>
