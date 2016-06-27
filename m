From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activator: 1.3.5 -> 1.3.10
Date: Mon, 27 Jun 2016 21:46:15 +0000
Message-ID: <16553.c228885652@nixpkgs.nixlore.dev>
In-Reply-To: <16553@nixpkgs.nixlore.dev>
References: <16553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16553#issuecomment-228885652
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could a project member re-trigger the Travis build? Seems it failed due to lack of disk space.

```
unpacking sources
unpacking source archive /nix/store/pwpjx1scbz2b33kpish3vb9fxyr09k6p-typesafe-activator-1.3.10.zip
activator-dist-1.3.10/repository/org.eclipse.jetty/jetty-util/8.1.15.v20140411/jars/jetty-util.jar:  write error (disk full?).  Continue? (y/n/^C) 
warning:  activator-dist-1.3.10/repository/org.eclipse.jetty/jetty-util/8.1.15.v20140411/jars/jetty-util.jar is probably truncated
do not know how to unpack source archive /nix/store/pwpjx1scbz2b33kpish3vb9fxyr09k6p-typesafe-activator-1.3.10.zip
note: build failure may have been caused by lack of free disk space
```
