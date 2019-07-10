From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Wed, 10 Jul 2019 21:50:20 +0000
Message-ID: <64565.r260373922@nixpkgs.nixlore.dev>
In-Reply-To: <64565@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#pullrequestreview-260373922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few suggestions, but i was able to build the package.

```
./result/bin/kjv --help
usage: kjv [flags] [reference...]

  -l      list books
  -W      no line wrap
  -h      show help
...
```
