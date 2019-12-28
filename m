From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Sat, 28 Dec 2019 20:48:47 +0000
Message-ID: <76283.c569450055@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-569450055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aargh, turns out there is a difference between

```bash
local -a user_args="()"
```

and

```bash
local -a user_args
user_args="()"
```
