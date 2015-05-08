From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GITK without rebuilding all of git.
Date: Fri, 08 May 2015 21:11:44 +0000
Message-ID: <7726.c100369515@nixpkgs.nixlore.dev>
In-Reply-To: <7726@nixpkgs.nixlore.dev>
References: <7726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7726#issuecomment-100369515
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then best to close this, and revisit once we have a more general solution for building packages in their many configurations?

IIRC for really common alternatives a seperate top level package is added to get hydra to build it, right? Experience says few people use gitk besides my self so I doubt this deserves that.
