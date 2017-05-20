From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix typo in manual about options without defaults
Date: Sat, 20 May 2017 14:31:12 +0000
Message-ID: <25934.c302876702@nixpkgs.nixlore.dev>
In-Reply-To: <25934@nixpkgs.nixlore.dev>
References: <25934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25934#issuecomment-302876702
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Nix is supposed to be non-strict & it's reasonable to expect similar behavior from its module system, so I think the caveat "if x is evaluated/used" is redundant.

@joachifm Good point. Here's another attempt for maximum clarity:

```
A default is not required; but if a default is not given, then
users of the module will have to define the value of the
option, otherwise an error will be thrown.
```
