From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Mon, 21 Sep 2015 16:30:00 +0000
Message-ID: <9978.c142035301@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142035301
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea!

it would be even cooler if you could paste the url of a Github project after the command and it would parse out the repo and user, and fetch and print the SHA of the latest revision, or maybe even print the `fetchFromGithub` block that you can copy-paste into your config file.

But that could be a future PR, or for somebody else (maybe me) to do.
