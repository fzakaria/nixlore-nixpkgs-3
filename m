From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reuse: 0.5.0 -> 0.5.2
Date: Mon, 28 Oct 2019 17:54:22 +0000
Message-ID: <72180.c547069961@nixpkgs.nixlore.dev>
In-Reply-To: <72180@nixpkgs.nixlore.dev>
References: <72180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72180#issuecomment-547069961
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>do you mind squash the commits?

i thought it makes sense to have the changes separate, so they could be reverted individually, like the src

is there a policy to squash all commits in a PR?

(you can also squash them with github when merging)

>If the pypi tar ball doesn't have tests, then I would prefer to pull from github

that makes sense. it actually has no tests there
