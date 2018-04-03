From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Tue, 03 Apr 2018 00:58:21 +0000
Message-ID: <38308.c378094171@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-378094171
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the indirect dependency rustc fails, even in master. I'll run a git bisect to hopefully find the cause. See https://hydra.nixos.org/build/72311474

Edit: Didn't find anything, maybe an impurity
