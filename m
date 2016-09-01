From: "myguidingstar-zz" <myguidingstar-zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [meta] The perfect ruby development platforms
Date: Thu, 01 Sep 2016 07:47:12 +0000
Message-ID: <13945.c244002259@nixpkgs.nixlore.dev>
In-Reply-To: <13945@nixpkgs.nixlore.dev>
References: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945#issuecomment-244002259
X-GitHub-Login: myguidingstar-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages like `gollum` and `sup` also expose bundler to PATH (besides each package's desired executable). Those bundler versions unnecessarily cause "collision" error. I think `bundler` should be made build dependency, not run-time dependency.
