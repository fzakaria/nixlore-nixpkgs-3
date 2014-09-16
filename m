From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 10:03:43 +0000
Message-ID: <4105.c55721628@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-55721628
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me:

```
$ nix-shell -p openjdk ant
[nix-shell:~]$ ant -version
Apache Ant(TM) version 1.9.3 compiled on December 23 2013
```
