From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: make xkbdir configurable
Date: Sat, 26 Dec 2015 00:57:25 +0000
Message-ID: <11930.c167268948@nixpkgs.nixlore.dev>
In-Reply-To: <11930@nixpkgs.nixlore.dev>
References: <11930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11930#issuecomment-167268948
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a problem here. I'm getting an evaluation error. Reverting this commit in my fork makes it go away.

```
error: in ‘toFile’: the file ‘options.xml’ cannot refer to derivation outputs
```
