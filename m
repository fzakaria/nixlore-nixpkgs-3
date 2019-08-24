From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.starlette: 0.12.4 -> 0.12.7
Date: Sat, 24 Aug 2019 00:04:45 +0000
Message-ID: <67092.c524496659@nixpkgs.nixlore.dev>
In-Reply-To: <67092@nixpkgs.nixlore.dev>
References: <67092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67092#issuecomment-524496659
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like the recent openssl 1.1 switch has caused trouble with `python37Packages.uvloop` more generally, and I'm not sure it's something I'm going to get time to look at this weekend.
