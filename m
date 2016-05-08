From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unarj probably vulnerable to buffer overflows, directory traversal
Date: Sun, 08 May 2016 00:57:27 +0000
Message-ID: <7332.c217681162@nixpkgs.nixlore.dev>
In-Reply-To: <7332@nixpkgs.nixlore.dev>
References: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332#issuecomment-217681162
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about setting `broken = true`, or changing the package name to something awful like unarj-vulnerable?

It would be nice to have a goal of at least not having packages with known vulnerabilities. The [nixpkgs monitor](http://monitor.nixos.org/) is a significant effort in this directoin.
