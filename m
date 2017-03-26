From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vis: 2016-10-09 -> 0.3
Date: Sun, 26 Mar 2017 16:17:47 +0000
Message-ID: <24356.c289294422@nixpkgs.nixlore.dev>
In-Reply-To: <24356@nixpkgs.nixlore.dev>
References: <24356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24356#issuecomment-289294422
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when starting vis, I get the following error message:

```
WARNING: could not find lpeg module
```

and

```
...n108110arbn9d9h-vis-0.3/share/vis/themes/default-256.lua:23: attempt to index local 'lexers' (a nil value)
```

Those errors sounds related to me (lpeg is a parser library).
