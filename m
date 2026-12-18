From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprwhspr-rs: add joeledwardson as maintainer
Date: Fri, 18 Dec 2026 14:01:34 +0000
Message-ID: <604211.c7842605351@nixpkgs.nixlore.dev>
In-Reply-To: <604211@nixpkgs.nixlore.dev>
References: <604211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604211#issuecomment-7842605351
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the pull request template https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md?plain=1.

In addition, your commit messages does not follow the [Automation/AI Policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency):

> In the case of LLM‐based AI tooling used for commits, this **must** be in the form of an `Assisted-by:` Git commit trailer, including at least the tool name and the primary model name and version used for the contribution. **A `Co-authored-by:` trailer does not satisfy this policy.**

While it is not explicitly forbidden to have both kinds of trailers, I believe a reasonable interpretation means that having a `Co-authored-by` trailer does not satisfy the "must be in the form" part of this policy.

---

I apologize in advance if I am mistaken, but from your past contributions on GitHub I have doubt that your contributions follow these items from the Automation/AI Policy:

> Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately, without simply forwarding messages back and forth to automated tools.

> In general, and subject to the exemptions below, prose in comments, issues, pull request descriptions, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.

Can you, as the actual user (not the "claude bot") confirm that you are aware of and intend to follow the Automation/AI Policy?
