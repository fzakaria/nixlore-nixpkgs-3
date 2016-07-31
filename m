From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Sun, 31 Jul 2016 19:19:52 +0000
Message-ID: <17407.c236451064@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236451064
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Proposal:** Use the _assignee_ as a triaging tool and to achieve de-duplication of effort

Assignment in this context would mean: "I think you know more about this than I do, feel
free to pass it on to someone else if aren't the right person or can't
handle this with the appropriate urgency", and **not** "I am asking you to do more work".

Triaging would then become relatively easy: go through issues & PRs that do not have an assignee and use @mentionbot's output, as well as `git log/blame` and personal knowledge to come up with a best guess assignee. Assignees will certainly be better placed to further refine that guess… 

Occasionally we would have to go through issues & PRs that were assigned but where the assignee has become unresponsive and re-triage those.

Another advantage is that looking through issues & PRs becomes very easy: either I'm triaging and querying for `no:assignee` or I'm looking at PRs & issues where I'm the assignee.

One disadvantage is that experienced contributors will end up with a disproportionately large share of PRs/issues. That is however mitigated by the fact that they can assign back to a less experienced contributors, while offering mentorship on how to resolve if the issue at hand is truly tricky.

For instance, if I assign a PR to @vcunat because I'm uncomfortable tackling it and he assigns it back to me, I should then feel much less timid about reviewing & merging it because a senior contributor has opined that I'm reasonably unlikely to damage things.
