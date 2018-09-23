From: "abhi18av" <abhi18av@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Sun, 23 Sep 2018 12:46:50 +0000
Message-ID: <47201.c423814128@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-423814128
X-GitHub-Login: abhi18av
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. Actually, I installed the docker package using the following command

`nix-env -iA nixpkgs.doker`

Do I need to change the configs in nixes as well to accommodate this ?

On Sun, Sep 23, 2018 at 1:14 PM Sarah Brofeldt <notifications@github.com>
wrote:

> Is this with virtualisation.docker.enable = true; ?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-423798284>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AMNNXujhpLGysAXs_3tp-8dozeOUvA90ks5udzv3gaJpZM4W1hJF>
> .
>
