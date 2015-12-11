From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Fri, 11 Dec 2015 14:03:54 +0000
Message-ID: <11506.c163943049@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-163943049
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of remaining things that bothers me is my own usage of `sudo` which is affected by `/etc/sudoers`. Is this a bad thing (e.g., can someone make such a config (perhaps invalid one) that `sudo` will reject dropping `root` privileges)? Would `su` be better?
