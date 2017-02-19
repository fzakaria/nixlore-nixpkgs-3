From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Fix ManageDocks bug
Date: Sun, 19 Feb 2017 14:57:48 +0000
Message-ID: <22380.c280924315@nixpkgs.nixlore.dev>
In-Reply-To: <22380@nixpkgs.nixlore.dev>
References: <22380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22380#issuecomment-280924315
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newer xmonad 0.13 is not even working for me:

```
k@z0 ~ 1 % xmonad --version  
xmonad 0.13
k@z0 ~ 0 % xmonad --recompile
xmonad: ghc: runProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```
