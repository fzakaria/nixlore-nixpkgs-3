From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Some cc-wrapper changes to better support darwin and clang
Date: Mon, 09 Feb 2015 01:02:35 +0000
Message-ID: <6237.c73444192@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237#issuecomment-73444192
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah! Ideal for me is:
- Hydra auto-builds PRs
- Hydra can tell if it's a mass rebuild, if the rebuild is above some threshold, it requires permission (in the form of a thumbs up in a comment, perhaps) to test the build
- Hydra auto tags things as mass rebuilds
- ???
- Profit
