From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diagrams-builder pgf backend
Date: Sun, 16 Sep 2018 04:06:09 +0000
Message-ID: <46672.c421688369@nixpkgs.nixlore.dev>
In-Reply-To: <46672@nixpkgs.nixlore.dev>
References: <46672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46672#issuecomment-421688369
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to require `haskellLib`, which I can't tell how to get access to.

Also, is it possible this is an underlying problem with the `diagrams-pgf` package? It seems like something that `jailbreak=true;` might solve, but I'm not sure exactly how to use that.
