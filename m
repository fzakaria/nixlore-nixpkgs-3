From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Sat, 17 Jun 2017 14:50:32 +0000
Message-ID: <26546.c309219562@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-309219562
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i've just pushed everything i could do with it, probably cannot continue it until i figure out how to add modules to apache perl search path. Any ideas?
```
Jun 17 17:49:53 Nyak httpd[16207]: AH00526: Syntax error on line 168 of /nix/store/kmjqycgwac84hdvqda4k49ji025qgrnz-httpd.conf:
Jun 17 17:49:53 Nyak httpd[16207]: Can't locate Apache2/Log.pm in @INC
```
