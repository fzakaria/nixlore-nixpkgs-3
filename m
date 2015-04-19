From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Sun, 19 Apr 2015 08:58:54 +0000
Message-ID: <5096.c94252596@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-94252596
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: It doesn't handle directories at all, nor does it dereference symlinks, but the checkCollision could be extended to handle that as well.
