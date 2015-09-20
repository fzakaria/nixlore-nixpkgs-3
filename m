From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:08:59 +0000
Message-ID: <9948.c141829168@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141829168
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I can confirm that when I run `iwconfig` I get:

```
[aaronlevin@aaronlevin-nixos:~]$ iwconfig 
enp11s0   no wireless extensions.

lo        no wireless extensions.
```

I'm unsure how to incorporate the changes suggested in that stack exchange answer.
