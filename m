From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Tue, 05 May 2020 10:30:54 +0000
Message-ID: <23018.c623976836@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-623976836
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to adapt the C wrapper for execline to arcanist. A
general solution as discussed in this issue would be considerably more work
I’m afraid.

On Tue, May 5, 2020 at 7:08 AM Steve Purcell <notifications@github.com>
wrote:

> I hit what I think is this issue in #86881
> <https://github.com/NixOS/nixpkgs/issues/86881> on Catalina, but I also
> note that @Profpatsch <https://github.com/Profpatsch> landed an execline
> executable in #71357 <https://github.com/NixOS/nixpkgs/pull/71357> which
> looks like it may have been related to this discussion. Any insights?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-623858705>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZQFUYNRBURDJL5LW6TRP6NLRANCNFSM4DAZC2SA>
> .
>
