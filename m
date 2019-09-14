From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.18.2 -> 1.20.2
Date: Sat, 14 Sep 2019 02:22:00 +0000
Message-ID: <68714.c531439597@nixpkgs.nixlore.dev>
In-Reply-To: <68714@nixpkgs.nixlore.dev>
References: <68714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68714#issuecomment-531439597
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  I've been chasing networkmanager git for some time,
and comparing these changes seems to have everything I found necesary so
far.

I found the symlinks for the dbus services weren't quite right...
I was going to suggest the change as part of this but since it's
orthogonal to this upgrade I made a separate PR and cc'd you :).

On Fri, 13 Sep 2019 16:05:44 -0700, worldofpeace <notifications@github.com> wrote:
> @worldofpeace requested your review on: NixOS/nixpkgs#68714 networkmanager: 1.18.2 -&gt; 1.20.2.
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/68714#event-2633755438Non-text part: text/html
