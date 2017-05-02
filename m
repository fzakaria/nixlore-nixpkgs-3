From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: fixup
Date: Tue, 02 May 2017 18:58:46 +0000
Message-ID: <25449.c298728746@nixpkgs.nixlore.dev>
In-Reply-To: <25449@nixpkgs.nixlore.dev>
References: <25449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25449#issuecomment-298728746
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, it's happening on Linux too:

https://travis-ci.org/NixOS/nixpkgs/jobs/228035419#L585

```nix-env``` should be failing in this case, right?
