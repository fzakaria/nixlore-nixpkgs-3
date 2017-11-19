From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cohttp: 0.99 => 1.0.0
Date: Sun, 19 Nov 2017 19:13:08 +0000
Message-ID: <31807.c345541605@nixpkgs.nixlore.dev>
In-Reply-To: <31807@nixpkgs.nixlore.dev>
References: <31807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31807#issuecomment-345541605
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `git-http`:

~~~
File "src/git-http/git_http.mli", line 47, characters 14-29:
Error: Unbound module Cohttp_lwt_s
~~~
