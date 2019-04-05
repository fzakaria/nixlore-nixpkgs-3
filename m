From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:12:27 +0000
Message-ID: <58997.c480205652@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480205652
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry hit the wrong button there while constructing a comment)

To move your changes to `staging` pick the current commit into a local checkout of the `staging-next` branch. Then force-push into your branch of this PR and edit the target branch to `staging-next`. (`staging-next` is where we gather changes that should be staged for inclusion into master in the next iteration)

https://help.github.com/en/articles/changing-the-base-branch-of-a-pull-request shows how to retarget to another branch.
