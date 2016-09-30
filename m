From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Fri, 30 Sep 2016 03:24:45 +0000
Message-ID: <5331.c250649982@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-250649982
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw this:

> The NixOS wiki is outdated and is being shut down. If you wish to add or improve NixOS documentation, please grab a ticket from the Move the wiki! milestone.

Anyway the answer is:

```
programs.fish.enable = true;
users.defaultUserShell = "/run/current-system/sw/bin/fish";
```

Easy!
