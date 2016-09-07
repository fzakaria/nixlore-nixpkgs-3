From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove travis builds.
Date: Wed, 07 Sep 2016 07:15:29 +0000
Message-ID: <18376.c245195545@nixpkgs.nixlore.dev>
In-Reply-To: <18376@nixpkgs.nixlore.dev>
References: <18376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18376#issuecomment-245195545
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm +0 on this. I do think it helps with PRs, because it doesn't give false positives.

Maybe instead we should [disable it on all branches](https://docs.travis-ci.com/user/customizing-the-build#Safelisting-or-blocklisting-branches) and leave it on for PRs?
