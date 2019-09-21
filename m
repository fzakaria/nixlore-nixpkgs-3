From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "man lsof" says can't open /run/current-system/sw/share/man/./version: No such file or directory
Date: Sat, 21 Sep 2019 20:26:11 +0000
Message-ID: <69225.c533827875@nixpkgs.nixlore.dev>
In-Reply-To: <69225@nixpkgs.nixlore.dev>
References: <69225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69225#issuecomment-533827875
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
<tilpner> ivan: lsof.8.gz contains ".so ./version"
<tilpner> I have no fix, but that seems to be responsible
<tilpner> You might have luck altering installPhase to copy that over
```
