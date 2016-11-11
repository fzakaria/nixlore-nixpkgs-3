From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: adding (python*Full) aliases for all versions of cpython
Date: Fri, 11 Nov 2016 22:59:53 +0000
Message-ID: <20350.c260075391@nixpkgs.nixlore.dev>
In-Reply-To: <20350@nixpkgs.nixlore.dev>
References: <20350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20350#issuecomment-260075391
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: infinite recursion due to `python27Full = python27Full`. When it evaluates, +1 from me :-)
