From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: make available as an application
Date: Sat, 31 Mar 2018 22:07:57 +0000
Message-ID: <38220.c377726842@nixpkgs.nixlore.dev>
In-Reply-To: <38220@nixpkgs.nixlore.dev>
References: <38220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38220#issuecomment-377726842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to also provide a library: https://magic-wormhole.readthedocs.io/en/latest/welcome.html#library.
However, you could add a global alias using [`toPythonApplication`](https://github.com/NixOS/nixpkgs/pull/36252).
