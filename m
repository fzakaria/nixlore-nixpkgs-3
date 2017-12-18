From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousepad: backport fix of issue 12134, resolves #14862
Date: Mon, 18 Dec 2017 17:53:58 +0000
Message-ID: <32818.c352504489@nixpkgs.nixlore.dev>
In-Reply-To: <32818@nixpkgs.nixlore.dev>
References: <32818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32818#issuecomment-352504489
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No: some hunks of the patch had to be rewritten on top of `0.4.0`, some hunks didn't apply because they were referencing a not-yet-existing code (revert)...
