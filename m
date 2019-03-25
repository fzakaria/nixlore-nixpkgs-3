From: "anton-trunov" <anton-trunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Mon, 25 Mar 2019 09:14:30 +0000
Message-ID: <58178.c476112260@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-476112260
X-GitHub-Login: anton-trunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl It doesn't seem to be an upstream bug, because I can install `0.11` with opam just fine.
```shell
$ opam info re2

<><> re2: information on all versions <><><><><><><><><><><><><><><><><><><><><>
name                   re2
all-installed-versions v0.11.0
...
```
