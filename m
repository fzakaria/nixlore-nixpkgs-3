From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-bin: Remove libfreetype.so [backport to 19.03]
Date: Wed, 27 Mar 2019 03:06:25 +0000
Message-ID: <58412.c476950401@nixpkgs.nixlore.dev>
In-Reply-To: <58412@nixpkgs.nixlore.dev>
References: <58412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58412#issuecomment-476950401
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry Thank you! For future reference: commit messages need to comply to the following simple guidelines https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes
When you are preparing a backport (thanks again for doing that!) please use `git cherry-pick -x <commit-id>` so that the hash of the original commit from master branch is recorded in the commit message.
