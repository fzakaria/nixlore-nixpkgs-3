From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Thu, 06 Aug 2015 15:56:15 +0000
Message-ID: <9009.c128417624@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-128417624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: sounds like you just want to use `git describe --all --first-parent`. Example in my case:

```
$ git co master^ && git describe --all --first-parent
remotes/ch/nixos-unstable-461-g2f97de9
```
