From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Tue, 19 Apr 2016 12:23:48 +0000
Message-ID: <14823.c211899043@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-211899043
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to me like what this PR actually does is change `php` to `php.out` and add apache modules to the list of stuff to strip (it already has a dev output). A mixup of some kind?
