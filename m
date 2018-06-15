From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 19:52:38 +0000
Message-ID: <42075.c397725488@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397725488
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like for some reason it couldn't find the utility to make an sha1sum
and proceeded to try and wipe any install files it made in /tmp

On Fri, Jun 15, 2018, 3:50 PM チルノ <notifications@github.com> wrote:

> @tenten8401 <https://github.com/tenten8401> Could you give more detail
> about that error please?
> Does something need to be added into the target packages?
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397725014>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AF42h5BWEGG82QnVQRsRpjsPXRTkUTQnks5t9BAHgaJpZM4Up9vv>
> .
>
