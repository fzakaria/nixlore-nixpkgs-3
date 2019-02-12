From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 01:53:19 +0000
Message-ID: <17126.c462580278@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462580278
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an answer for this. Didn't realize this was already a thread. Here's my answer, with proof that allowUnfree should be true by default, on top of the great arguments here.

**Set `allowUnfree = true` by default and change name** #55616

As for this response:
> I tried, and I think it's hard to find strong consensus on this point.

You're not going to get consensus when those who disagree are disagreeing for highly individualized reasons. Their reasons are inherently incorrect for use in a policy. Policy should be approached from the point of view of the person you are applying the policy to, not the person making the policy. It's retarded to do it any other way.
