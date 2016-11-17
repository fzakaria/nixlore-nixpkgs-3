From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Thu, 17 Nov 2016 13:38:08 +0000
Message-ID: <16779.c261248189@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-261248189
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh ok, makes sense, thx!

On Wed, Nov 16, 2016, 9:40 PM Vladimír Čunát notifications@github.com
wrote:

> @offlinehacker https://github.com/offlinehacker: the easiest way is to
> use matching NixOS and nixpkgs versions (it's enough that they don't differ
> on wayland being >= 1.10).
> 
> —
> You are receiving this because you were mentioned.
> 
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-261064973,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAjvS6vcX2CuC7YtFbHcnIXdmRePiX1gks5q-2oigaJpZM4JHQhE
> .
