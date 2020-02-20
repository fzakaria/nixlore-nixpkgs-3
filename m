From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: add llvm to buildInputs
Date: Thu, 20 Feb 2020 06:49:11 +0000
Message-ID: <80602.c588637807@nixpkgs.nixlore.dev>
In-Reply-To: <80602@nixpkgs.nixlore.dev>
References: <80602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80602#issuecomment-588637807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably just my personal taste, but I would say something that expresses my "intent". so `rls: add missing llvm dependency` or `rls: fix build`. `add llvm to buildInputs` is very clear as to what you did, but not why you did that.

that being said, diff LGTM
