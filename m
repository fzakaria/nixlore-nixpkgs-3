From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang without X dependencies
Date: Mon, 18 Sep 2017 16:41:24 +0000
Message-ID: <29518.c330281551@nixpkgs.nixlore.dev>
In-Reply-To: <29518@nixpkgs.nixlore.dev>
References: <29518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29518#issuecomment-330281551
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to implement whatever solution is preferred in nixpkgs to
implement headless variants of these packages. IIUC, current builder for
Erlang has enough flags to restart build a headless version of it, so it
seem to be purely question how to represent it.

On 18 Sep 2017 6:30 PM, "Daniel Peebles" <notifications@github.com> wrote:

> Also possibly related to the (stalled) #29135
> <https://github.com/NixOS/nixpkgs/issues/29135>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/29518#issuecomment-330278581>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AACBoYoF2RS2nMdfnK4PhpmjSjSPSKV2ks5sjpq_gaJpZM4PacYa>
> .
>
