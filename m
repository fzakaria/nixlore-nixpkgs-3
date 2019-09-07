From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] signal-desktop: 1.26.2 -> 1.27.1 (backport)
Date: Sat, 07 Sep 2019 08:24:56 +0000
Message-ID: <68232.c529086450@nixpkgs.nixlore.dev>
In-Reply-To: <68232@nixpkgs.nixlore.dev>
References: <68232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68232#issuecomment-529086450
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Perhaps you should add a comment in the expression like?
```
Please backport all updates. signal-desktop has no backwards compatibility and old releases expire.
```
