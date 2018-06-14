From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: 0.90 -> 0.91
Date: Thu, 14 Jun 2018 21:52:46 +0000
Message-ID: <42013.c397449915@nixpkgs.nixlore.dev>
In-Reply-To: <42013@nixpkgs.nixlore.dev>
References: <42013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42013#issuecomment-397449915
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcompris fails to start:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
Aborted
```

So, it seems this PR needs human intervention :/
