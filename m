From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Fri, 19 Oct 2018 09:22:28 +0000
Message-ID: <48664.c431301488@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431301488
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JIT support requires a configure time flag: https://www.postgresql.org/docs/11/static/install-procedure.html#CONFIGURE-WITH-LLVM

I am not saying we should set that up now, just wondering if we should introduce an option to support it.
