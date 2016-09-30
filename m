From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Fish
Date: Fri, 30 Sep 2016 03:25:44 +0000
Message-ID: <13223.c250650064@nixpkgs.nixlore.dev>
In-Reply-To: <13223@nixpkgs.nixlore.dev>
References: <13223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13223#issuecomment-250650064
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, the wiki is wrong. Fish works out of the box like this:

```
programs.fish.enable = true;
users.defaultUserShell = "/run/current-system/sw/bin/fish";
```
