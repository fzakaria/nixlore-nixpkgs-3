From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 08 Jun 2018 00:56:49 +0000
Message-ID: <39580.c395612013@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395612013
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what I mostly dislike with “headless” is that it’s pretty vague. There’s not really a headless configure flag - usually you just need to disable all of the GUI backends. My goal with these options is that they will make sense for packages to use without having to make a judgement call on what it means to be headless. I think a headless “profile” makes sense though.
