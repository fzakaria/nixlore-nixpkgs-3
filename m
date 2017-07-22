From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Sat, 22 Jul 2017 12:55:04 +0000
Message-ID: <26680.c317181867@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-317181867
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whenever you override a phase, you must call the pre- and post-hooks

OK, I've pushe a fix to call the hooks, and with that it builds without error.

But I get this new error when trying to run it:

```
$ meshlab
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
```
