From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of builtins.toPath.
Date: Tue, 22 May 2018 20:47:55 +0000
Message-ID: <40937.c391135377@nixpkgs.nixlore.dev>
In-Reply-To: <40937@nixpkgs.nixlore.dev>
References: <40937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40937#issuecomment-391135377
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I entirely agree. The semantics of `builtins.toPath` are strange at best.
