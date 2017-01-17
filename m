From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 10:37:27 +0000
Message-ID: <21943.c273099401@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273099401
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra "Works fine" until we try to use any of the cloud providers out
there? I want to expand use of NixOS; it makes it hard for me to argue to
do that when building a simple image takes half an hour because it assumes
things that force us to use a different compute provider just because
nobody thought that avoiding incidental global resource use was worth
slightly more cautious code? You may be the only Hydra out there today but
I'm trying to change that and it'll be hard if you fight changes that make
it easier for others to spin them up...
On Tue, Jan 17, 2017 at 04:43 Eelco Dolstra <notifications@github.com>
wrote:

> Not really in favor of this. The VM implementation works fine and doesn't
> require tricks like fakechroot or cptofs.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273067542>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPymlA4aBx6aQwzZEDjnVrotf1zH_ks5rTI0qgaJpZM4LlNZN>
> .
>
