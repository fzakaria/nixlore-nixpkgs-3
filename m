From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.6 -> 0.3.1
Date: Thu, 26 Sep 2019 19:42:12 +0000
Message-ID: <69578.r293959620@nixpkgs.nixlore.dev>
In-Reply-To: <69578@nixpkgs.nixlore.dev>
References: <69578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69578#pullrequestreview-293959620
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work
leaf package

thought this was funny:
```
git-secret: abort: command --help not found.
usage: git secret [--version] [add|cat|changes|clean|hide|init|killperson|list|remove|reveal|tell|usage|whoknows]
```
apparently `git secret killperson` is a command

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
