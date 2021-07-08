From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Thu, 08 Jul 2021 20:05:09 +0000
Message-ID: <84446.c876709711@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-876709711
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to move forward on this PR which is in a pretty good shape:

- Several people like the idea and its implementation,
- Nobody is complaining,
- Backward compatibility is supported,
- A warning is emitted explaining how to migrate to the new interface,
- Tests are passing.

@eonpatapon could you add a release note mentionning the wordpress implementation change and explaining the backward compatibility will be removed for 22.05.
You should also rebase it on master to check tests are still green.

@mohe2015 I think the current implementation of this PR is an improvement and there is a consensus on it. So, we could move forward on it and continue to discuss on other improvements in some followups PRs.

~~@AndersonTorres~~ @aanderse   @mmilata as previous wordpress module contributors, do you see any issue  with these changes? Ideally, do you approve it? :)

I would then propose to wait for 1 week more (once my requested changes are applied) and if nobody complains, merge it.
What do you think?
