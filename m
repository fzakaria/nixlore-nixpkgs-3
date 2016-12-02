From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALPS TouchPad in absolute mode
Date: Fri, 02 Dec 2016 03:47:07 +0000
Message-ID: <20189.c264366682@nixpkgs.nixlore.dev>
In-Reply-To: <20189@nixpkgs.nixlore.dev>
References: <20189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20189#issuecomment-264366682
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this works, but for me adding
```
services.synaptics.enable = true;
```
fixed the problem.
