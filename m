From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-opensteamworks: 1.6.1 -> git-2018-08-02
Date: Wed, 10 Oct 2018 11:14:12 +0000
Message-ID: <48102.c428533491@nixpkgs.nixlore.dev>
In-Reply-To: <48102@nixpkgs.nixlore.dev>
References: <48102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48102#issuecomment-428533491
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b Sure, I've gone and fixed that. Although I suspect the intention is more about version names being independent from the chosen SVC; `grep -RP 'git-(?:\d|\$)' ~/nixpkgs/` isn't a very complicated pattern, and gives only a handful of false positives. On that note: it looks like there's 100-ish packages using `git-${somedate}`, might be a good idea for someone to do a cleanup PR to change those over.
