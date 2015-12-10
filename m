From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Thu, 10 Dec 2015 12:17:25 +0000
Message-ID: <11584.c163593834@nixpkgs.nixlore.dev>
In-Reply-To: <11584@nixpkgs.nixlore.dev>
References: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584#issuecomment-163593834
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeds in the `release-15.09` branch, too:

```
$ nix-build ~/.nix-defexpr -A rPackages.maps
/nix/store/6dn61i6ifdwnfsh7qz17qn177d54x4j6-r-maps-3.0.0-2
```

That command used revision 1a86bf8aae151c40747f4e47e791356ff0084e2b. I suppose this issue will go away after a channel update.
