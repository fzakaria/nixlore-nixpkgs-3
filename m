From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Sat, 04 Mar 2017 15:30:09 +0000
Message-ID: <4491.c284158447@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-284158447
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should an issue for sha1 be opened ?

~~~
$ git grep "sha1 ="|wc -l
8839

$ git grep "sha256 ="|wc -l
39903
~~~

Node-packages are top 1 on sha1  ( https://github.com/svanderburg/node2nix/issues/39 )
~~~
$ git grep "sha1 ="|grep node-packages|wc -l
7562
~~~
