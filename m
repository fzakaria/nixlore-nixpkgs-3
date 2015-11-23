From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 14:03:37 +0000
Message-ID: <10952.c158939987@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-158939987
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said upthread, it makes sense to keep both versions because some platforms (such as NixOS) are slow to support the new incompatible releases. But a week ago, it was not only NixOS.

Of course, one of the strengths of Nix is the ease with which you can have multiple versions of the software in the package tree and move between them without breaking the whole system. So some people will not have any trouble maintaining a private branch of nixpkgs, but some will.

Regarding 0.11 and discovery, it is NOT broken. You can run your own discovery server and it works quite well. That's kinda the point ;) Also, you can use Syncthing without any discovery servers if you configure your nodes with static addresses or DNS.
