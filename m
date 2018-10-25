From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 25 Oct 2018 03:17:48 +0000
Message-ID: <46534.c432900359@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-432900359
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, tag me on it if you would please :).

I just wanted to draw attention towards it so it wasn't overlooked.

Some bootstrap issues --although not sure this one-- have been
surprisingly buried and only noticed long after the breaking commits
when upgrading (or using an alternative :P) libc or so.

As a result I may be a bit overly concerned but better safe
than sorry and easy enough to check if you know to do so :).

There are enough factors in my environment that it's possible
it's due to some other complication (maybe even a simple typo dropping
the conditionals on my part!) but instead of worrying about that
let's just proceed and check things are good :).

(as you suggest)

Thanks, have a good one!

On Wed, 24 Oct 2018 18:58:34 -0700, John Ericson <notifications@github.com> wrote:
> Linux bootstrap? Weird and bummer. I'll open the clean up PR tomorrow so we have something to investigate.
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-432886789Non-text part: text/html
