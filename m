From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 2.1.0 -> 2.1.2
Date: Fri, 09 Sep 2016 11:11:26 +0000
Message-ID: <18434.c245885198@nixpkgs.nixlore.dev>
In-Reply-To: <18434@nixpkgs.nixlore.dev>
References: <18434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18434#issuecomment-245885198
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested, works fine and fixes the two issues I had with the previous version:
- multi-account was broken
- link clicking

```
$ glxinfo  | grep DRI
    Device: Mesa DRI Intel(R) HD Graphics 520 (Skylake GT2)  (0x1916)
OpenGL renderer string: Mesa DRI Intel(R) HD Graphics 520 (Skylake GT2) 
```
