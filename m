From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Thu, 10 Apr 2014 09:01:01 +0000
Message-ID: <1985.c40056698@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40056698
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. Does systemd need recent kernel headers, or a recent kernel? The systemd README specifies the following requirements:

```
        Linux kernel >= 3.0
        Linux kernel >= 3.3 for loop device partition support features with nspawn
        Linux kernel >= 3.8 for Smack support
```
