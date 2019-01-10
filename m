From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Thu, 10 Jan 2019 00:16:36 +0000
Message-ID: <21906.c452922026@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-452922026
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that consistency is reinforced only within each language ecosystem.

Though globally,
```
$ ag buildinput | ag '\[.*packages' | wc -l
222
$ ag inherit | ag 'packages\)' | wc -l
241
```
the former has caught up in usage.
