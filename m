From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Wed, 11 Apr 2018 05:02:05 +0000
Message-ID: <34508.c380327918@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-380327918
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the out of space error refers to the store under /mnt, the install
runs under a chroot.

So the problem is something else. Very odd.

On Tue, Apr 10, 2018, 6:11 PM Sondre Nilsen, <notifications@github.com>
wrote:

> I’m getting this issue right now when trying to install 18.03 sadly.
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-380158474>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlno0bDbxBoxGPnp6drMkrujmWYq_ks5tnNmvgaJpZM4R2bq3>
> .
>
