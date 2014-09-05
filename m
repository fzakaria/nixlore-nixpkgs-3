From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Fri, 05 Sep 2014 15:54:11 +0000
Message-ID: <3545.c54643758@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-54643758
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bosu I'd say don't close it, some other may jump on this and see the issues.

I would copy the relevant bits to an issue and close the PR.

Rationale: this PR doesn't contain much code, and a PR is something with
a clear perspective to be merged or rejected. I tried to prune PRs so
that new PRs don't get lost (hm… how similar to ZHF explanation…) and
for issues it is obvious that we will have long-running issues anyway.

If we leave this open as-is, we just create an issue declared to be 
a PR.
