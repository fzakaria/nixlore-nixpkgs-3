From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutegram: Build with qt59
Date: Wed, 24 Jan 2018 00:36:10 +0000
Message-ID: <33823.c359980552@nixpkgs.nixlore.dev>
In-Reply-To: <33823@nixpkgs.nixlore.dev>
References: <33823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33823#issuecomment-359980552
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get yet another error (on xmonad, no KDE):

```
result/bin/cutegram 
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
fish: “result/bin/cutegram” terminated by signal SIGABRT (Abort)
```
