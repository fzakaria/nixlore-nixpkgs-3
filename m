From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scripted network doesn't bring bridges up
Date: Sun, 11 Nov 2018 11:15:11 +0000
Message-ID: <50208.c437661412@nixpkgs.nixlore.dev>
In-Reply-To: <50208@nixpkgs.nixlore.dev>
References: <50208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437661412
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it actually does on reboot. So I guess that is a bug then right?

On Sun, Nov 11, 2018, 11:45 volth <notifications@github.com wrote:

> As far as I understand it, networking.interfaces.arian is obligatory, it
> has settings like IP addresses, while networking.bridges.arian.interfaces
> is a list of enslaved interfaces. So the latter alone should not create a
> bridge.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437659606>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWo2DY8Xs1s8Iv38UsCje1lZJklid8ks5ut__hgaJpZM4YYKRW>
> .
>
