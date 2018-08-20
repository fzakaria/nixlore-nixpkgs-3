From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 15:08:05 +0000
Message-ID: <45364.c414350681@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-414350681
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are like three or four dependencies with openblas in the name, a few of which seem to have to do with `pkg-config`. I should change them all to `blas`? Or do I just have to change the input to `sage` in `all-packages` and it will propagate by itslef?
