From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out why nix does not try to fetch from hydra
Date: Sat, 26 Jan 2019 13:36:43 +0000
Message-ID: <54589.c457831705@nixpkgs.nixlore.dev>
In-Reply-To: <54589@nixpkgs.nixlore.dev>
References: <54589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54589#issuecomment-457831705
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the nix-diff utility to check where 2 .drv files are different. Output won't be so pleasant, but it's a start to give some ideas. Maybe some option you thought it was unrelated is affecting. I had the same issue with libreoffice lately, yet couldn't determine the root of the issue.
