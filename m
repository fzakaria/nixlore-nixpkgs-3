From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start Dropbox due to missing libXert
Date: Mon, 30 Oct 2017 10:06:43 +0000
Message-ID: <15356.c340398724@nixpkgs.nixlore.dev>
In-Reply-To: <15356@nixpkgs.nixlore.dev>
References: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-340398724
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's the way to go. I personally think anything that's shipped as a
binary should probably go down the FHS path.

On Wed, Oct 25, 2017 at 12:10 PM, Thomas Tuegel <notifications@github.com>
wrote:

> I think we may need to switch to using an FHS user environment for Dropbox
> in Nixpkgs, because I can't seem to get the latest version working any
> other way. ☹️
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-339295543>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABRjo8PSaq1LKtClJahNPWxc0Fe8v-Eks5svxcqgaJpZM4IbBvU>
> .
>
