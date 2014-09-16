From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 14:26:37 +0000
Message-ID: <4105.c55750624@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-55750624
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But isn't the point to minimize the opportunity of "works for me"-style problems?

Ant needs a JRE at runtime so why, in principle, shouldn't it depend on one? If I were to change the ant expression to build the java code rather than download the binary tarball, would the answer be different? 

> On Sep 16, 2014, at 6:03, Eelco Dolstra notifications@github.com wrote:
> 
> It works for me:
> 
> $ nix-shell -p openjdk ant
> [nix-shell:~]$ ant -version
> Apache Ant(TM) version 1.9.3 compiled on December 23 2013
> —
> Reply to this email directly or view it on GitHub.
