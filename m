From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Wed, 17 Oct 2018 12:57:19 +0000
Message-ID: <48471.c430617308@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430617308
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've thought about this a bit and I'm thinking that in order to do proper alphabetical sorting we would need the AST representation of the file. This could also be helpful in enforcing a style to files and many other things. I really liked your project [pythoninx](https://github.com/Mic92/pythonix) and have played with it. Does [nix/libexpr](https://github.com/NixOS/nix/tree/master/src/libexpr) expose the AST that could somehow be exposed in python? 

Also in regards to sorting I think that normalized sorting would be helpful. For example `Example1_a-sDF` would be sorted as  `example1-a-sdf`.
