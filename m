From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.10 -> 2.2.11
Date: Fri, 16 Nov 2018 14:16:41 +0000
Message-ID: <49831.c439406132@nixpkgs.nixlore.dev>
In-Reply-To: <49831@nixpkgs.nixlore.dev>
References: <49831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49831#issuecomment-439406132
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I guess I should have gone for that approach, but hydra seems to have done a good job at the moment: https://hydra.nixos.org/eval/1489936 (less than 200 jobs to go at the moment). And I actually said in the PR message that I would backport those to `staging-18.09`, not `release-18.09`… This is definitely my mistake.

But since it is done, and hydra already did most of the job, I think we should leave it there.
