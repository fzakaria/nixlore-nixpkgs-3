From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 17 Nov 2017 11:05:00 +0000
Message-ID: <25274.c345214458@nixpkgs.nixlore.dev>
In-Reply-To: <25274@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#issuecomment-345214458
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just found your weechat patch. If such an approach is applicable to weechat scripts as well, I'll close this and open another PR

> On 17. Nov 2017, at 10:32 AM, Linus Heckemann <notifications@github.com> wrote:
>
> Yes, in principle: they're concerned with different parts of weechat, mine is for plugins and yours for scripts. I think the "patch weechat to search an alternative path" approach would be nicer than building a FHS env for scripts too, but I don't see any reason the latter approach would be incompatible with this PR either.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
