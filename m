From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logilab_common: 0.63.2 -> 1.4.1
Date: Sun, 17 Sep 2017 13:56:09 +0000
Message-ID: <29486.c330046838@nixpkgs.nixlore.dev>
In-Reply-To: <29486@nixpkgs.nixlore.dev>
References: <29486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29486#issuecomment-330046838
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pylint definitely does. I ran it against some local python code and it
output a bunch of stuff I was doing wrong :) As for astroid, I'm not that
familiar with it but I was able to open python and `import astroid` after
running nix-shell -p python36Packages.astroid -I nixpkgs=./

On Sun, Sep 17, 2017 at 3:05 AM Frederik Rietdijk <notifications@github.com>
wrote:

> Astroid and pylint still function?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/29486#issuecomment-330025565>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAnvxcfggj-aJTRV4UuRK8FF5KOHotTaks5sjMSdgaJpZM4PaAM7>
> .
>
