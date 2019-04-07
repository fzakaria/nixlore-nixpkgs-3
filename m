From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: 56.0.3051.99 -> 58.0.3135.127
Date: Sun, 07 Apr 2019 21:34:01 +0000
Message-ID: <58735.r223602456@nixpkgs.nixlore.dev>
In-Reply-To: <58735@nixpkgs.nixlore.dev>
References: <58735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58735#pullrequestreview-223602456
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds locally but fails to start up:
```
$ opera
opera: error while loading shared libraries: libatspi.so.0: can
such file or directory
```
looks like a missing dependency
