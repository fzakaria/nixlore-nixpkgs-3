From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:22:02 +0000
Message-ID: <9948.c141830991@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141830991
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin Try putting that snippet in your config. I just started a kernel build to sanity check it, and it looks like I got the incantation right:

```
QUESTION:     PCIE bus interface support for FullMAC driver, NAME: BRCMFMAC_PCIE, ALTS: Y/n/?, ANSWER: y
```
