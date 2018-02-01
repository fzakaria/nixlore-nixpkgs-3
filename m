From: "lexleogryfon" <lexleogryfon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: runCommand
Date: Thu, 01 Feb 2018 22:10:49 +0000
Message-ID: <25507.c362419196@nixpkgs.nixlore.dev>
In-Reply-To: <25507@nixpkgs.nixlore.dev>
References: <25507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25507#issuecomment-362419196
X-GitHub-Login: lexleogryfon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump! Actually I quite surprised from the fact that I encountered same issue, after a year since OP noticed, and it still not resolved.

NIX need full API documentation of stdlib like https://docs.oracle.com/javase/7/docs/api/ and https://docs.python.org/3/library/index.html manner.

1) all functions of nixpkgs.* like runCommand , all lib.* and all builtins should be documented in clean manner (list, reference) when documentation explains what arguments those functions do accept, and what actions do they perform\return.

 As of current date, many of those internal functions are not documented at https://nixos.org/nix/manual/ https://nixos.org/nixpkgs/manual

2) there are no examples in documentation how generate your own specific configuration files, from your templates and your.nix.option.variables
