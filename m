From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Improve backport instructions
Date: Wed, 22 Apr 2020 17:50:18 +0000
Message-ID: <85727.c617932418@nixpkgs.nixlore.dev>
In-Reply-To: <85727@nixpkgs.nixlore.dev>
References: <85727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85727#issuecomment-617932418
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>people use git differently.

>a more realistic goal is to aim at unambiguity

yes, that was my goal. currently the instructions in the README and Manual produce different results

and even tho i work every day with git, i use cherry-pick just for backporting in nixpkgs which i don't do that often. so i just followed the instructions and committed to my local release-20.03. the branch is wasted now :( the proposed change would help here. we don't really need the `git push` command there, that's basic git

is it encouraged to backport multiple commits in a PR? for example 20 package updates? or 6 changes to NixOS modules that fix problems? or only with small fixes?
