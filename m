From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Add encouragement to review PRs
Date: Sat, 23 Mar 2019 10:07:55 +0000
Message-ID: <58098.c475857142@nixpkgs.nixlore.dev>
In-Reply-To: <58098@nixpkgs.nixlore.dev>
References: <58098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58098#issuecomment-475857142
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say we could suggest the option of `nix-review` with testing a random subset of rev-deps if either the rebuild amount is low or the person feels like running a long build.

I don't know if we want to remind people to read the diff and test the changes they understand and find probably OK: malicious changes that are dangerous to test are possible, and the risk probably grows with popularity…
