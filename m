From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 15 May 2017 18:21:57 +0000
Message-ID: <24314.c301560684@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301560684
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings are annoying, but before this PR some OMF configurations
result in unusable shells (possibly a broken login manager, as happens with
SDDM) and nix-shell doesn't work with Fish on NixOS. Those seemed urgent to
me, and I developed against 17.03 also because that's what I ran. I'm sorry
it ended up causing such trouble! :-(

I'll have to think about how to handle this better in the future.

I'm about to go on vacation with my family, and I'll have no internet
access for a week in a few hours. I'd hate for my PR to break your workflow
and then be unaccountable to you while your system is broken.

I am not sure I'll be able to get my laptop online (I'm writing this from
my phone, which cannot tether) but in case it is possible, can I get some
more info about the mosh issue? That sounds serious.

On Mon, May 15, 2017, 10:47 AM Sean Parsons <notifications@github.com>
wrote:

> @Mic92 <https://github.com/mic92> Given that this PR is the source of the
> above warnings and the mosh failure above (both hitting me), shouldn't it
> be reverted out of 17.03?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301550338>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ADCJbq1ExppjXdqlJoM1y2MXfNPt_ekzks5r6I-wgaJpZM4MpDCu>
> .
>
