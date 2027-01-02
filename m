From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "git: compress closure"
Date: Sat, 02 Jan 2027 13:12:19 +0000
Message-ID: <610395.c8307631800@nixpkgs.nixlore.dev>
In-Reply-To: <610395@nixpkgs.nixlore.dev>
References: <610395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610395#issuecomment-8307631800
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Winter,
> 
> I think I'm seeing something different:
> 
> * I submitted the PR in Oct 10, 2026. The design and approach of the PR hasn't fundamentally changed since then.
> 
> * From my POV, the change is good and has been thoroughly tested on all the architectures, and cross I have access to.
> 
> * I have been told the review would come after the branch off. No signal since then.
> 
> * Both times when I'm making moves to merge, there I get an immediate reaction.
> 
> 
> I hope you see I'm not trying to be disrespectful. My understanding of the maintainer etiquette is that when maintainers are non-responsive, it's ok to merge so we're able to make some progress.

Yeah, I agree. I'd have liked to review this thoroughly, but I haven't managed to do so in a timely fashion.

As I understand it, self-merging is fine provided (a) people have had an appropriate chance to review and respond, including reviewing and responding to any ongoing conversation, and (b) the merge doesn't break things.[^0]  In this case, there has been plenty of opportunity to review, and @zimbatm is clearly happy nothing should be broken.

If there's evidence that there's something broken that ought to have been fixed pre-merge, I think it'd be appropriate to merge this PR promptly, but as far as I know there's no evidence of anything specific. Meanwhile, I'll add reviewing this PR to my to-do list in place of #572595, and hopefully get to thinking them through slightly more quickly!

[^0]: https://github.com/NixOS/nixpkgs-committers/blob/main/README.md#committer-responsibilities
