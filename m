From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reuse: 0.5.0 -> 0.5.2
Date: Mon, 28 Oct 2019 17:57:31 +0000
Message-ID: <72180.c547071365@nixpkgs.nixlore.dev>
In-Reply-To: <72180@nixpkgs.nixlore.dev>
References: <72180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72180#issuecomment-547071365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a policy to squash all commits in a PR?

https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches , specifically: 
```
If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. Use git rebase -i. 
```
i would consider fixing a license to fall under that category
