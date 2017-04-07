From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix substitute stdenv command in setup.sh?
Date: Fri, 07 Apr 2017 15:17:56 +0000
Message-ID: <24372.c292565613@nixpkgs.nixlore.dev>
In-Reply-To: <24372@nixpkgs.nixlore.dev>
References: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372#issuecomment-292565613
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Using `sed` it can be done by using something like this:

```sh-session
$ sed -e 's/foo1/bar1/; t' -e 's/foo2/bar2/; t'
```
