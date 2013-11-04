From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add GNU Screen program module
Date: Mon, 04 Nov 2013 21:32:37 +0000
Message-ID: <1168.c27724602@nixpkgs.nixlore.dev>
In-Reply-To: <1168@nixpkgs.nixlore.dev>
References: <1168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1168#issuecomment-27724602
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what does this module really add? I mean, if users want an /etc/screenrc, then can always set

```
environment.etc."screenrc".text = "bla";
```

which is hardly more verbose than

```
programs.screen.screenrc = "bla";
```
