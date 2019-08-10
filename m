From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sat, 10 Aug 2019 19:12:00 +0000
Message-ID: <54425.c520172857@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#issuecomment-520172857
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The status update that shows a [somewhat] viable `sr.ht` finally. Really only tested `meta`, `git`, and `paste` while `todo`, `man`, and `hg` works fine [so far] from my tinkering. Local nixpkgs consist of https://github.com/NixOS/nixpkgs/pull/66401, https://github.com/NixOS/nixpkgs/pull/65109, and https://github.com/NixOS/nixpkgs/pull/54425 on top of 2da00ae7b4942e3946041d1e0b19120a457d33e3 with a nixops configuration here [1].

In terms of other stuff, the mailing/mail server will probably be the last thing that'll work since I hardly have any experience setting that up. I'll probably just setup the web interfaces for `dispatch`, `lists`, and `builds` while focusing on `builds` so it'll be completed before I head for the dorms in college.

[1] https://gist.github.com/eadwu/e633df2660b316f3d09974594cb519e5
