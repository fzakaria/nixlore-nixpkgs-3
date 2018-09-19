From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Wed, 19 Sep 2018 06:54:30 +0000
Message-ID: <46682.c422678351@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-422678351
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reverted the previous bump (#46057) on staging in 5a9c9162228bc0e3d13b316ecf1578bee2cd32e1
- applied it to master in b026786e77ac4752aee44da47f0597917049dee6
- applied this to master in 2608649de70a77f13306d155a1d96a0763a09d9d
