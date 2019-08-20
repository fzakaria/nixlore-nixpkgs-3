From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] out-of-tree: init at 1.0.1
Date: Tue, 20 Aug 2019 23:45:58 +0000
Message-ID: <67136.r277494693@nixpkgs.nixlore.dev>
In-Reply-To: <67136@nixpkgs.nixlore.dev>
References: <67136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67136#pullrequestreview-277494693
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, the following is just some general cleanup with the expression and `platforms` adjustment.

Could you move adding yourself to the maintainers list as a separate commit? (ordered before adding the package).

Like
```
maintainers: add dump_stack
```

It also appears you've diverted from having the maintainer attribute being your github handle.
I'd just want to note this could be confusing to some people in nixpkgs.
