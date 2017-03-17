From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Fri, 17 Mar 2017 12:42:31 +0000
Message-ID: <23924.c287344088@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-287344088
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`trunk-combined` still can't be evaluated by Hydra, so this won't be enough, I'm afraid.

Well, you are right, of course.

I think this change does nothing for evaluation but increases the 
chances of build success after the evaluation is fixed. As I don't use
channels I won't notice the moment when this PR becomes immediately
relevant, so I merge it now.
