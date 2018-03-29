From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Thu, 29 Mar 2018 09:00:41 +0000
Message-ID: <32819.c377170786@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-377170786
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer of SolveSpace here. The menu issue *might* be a SolveSpace bug related to how its own OpenGL operations interact with GTK3 OpenGL rendering, but I could never track it down no matter how hard I tried. Could also be a GTK3 bug, though that's less likely. So this is not necessarily a packaging bug.
