From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EDIT: nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 12:55:15 +0000
Message-ID: <3105.c47339988@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105#issuecomment-47339988
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't docker run containers in a private PID namespace?

The systemd manpage suggests you shouldn't use this option:

```
These options are hence of little use except for debugging. Note that it is not supported booting and maintaining a full system with systemd running
in --system mode, but PID not 1. In practice, passing --system explicitly is only useful in conjunction with --test.
```
