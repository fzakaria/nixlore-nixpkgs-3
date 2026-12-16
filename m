From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.clr-loader: fix build
Date: Wed, 16 Dec 2026 15:41:21 +0000
Message-ID: <603034.c7776524429@nixpkgs.nixlore.dev>
In-Reply-To: <603034@nixpkgs.nixlore.dev>
References: <603034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603034#issuecomment-7776524429
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216154121.zTjtZLYUlWVsMPSwv5UqH7lt8HWCkKQ3MhzBCEsofx0@z>

pythonnet is failing with:
```
Checking runtime dependencies for pythonnet-3.0.5-py3-none-any.whl
  - clr-loader<0.3.0,>=0.2.7 not satisfied by version 0.3.1
```
I'll take a look, but it's not a regression with this PR.
