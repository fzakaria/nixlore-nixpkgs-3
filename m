From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scripted network doesn't bring bridges up
Date: Sun, 11 Nov 2018 10:19:53 +0000
Message-ID: <50208.c437658108@nixpkgs.nixlore.dev>
In-Reply-To: <50208@nixpkgs.nixlore.dev>
References: <50208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437658108
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a list. I typoed.

On Sun, Nov 11, 2018, 03:11 volth <notifications@github.com wrote:

> networking.bridges.arian.interfaces = {};
>
> Shouldn't there be a list ?
> networking.bridges.arian.interfaces = [];
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437637530>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWo-N3KFh_VQsZcpU5Ml5rS9TWYJmYks5ut4c5gaJpZM4YYKRW>
> .
>
