From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 19:24:26 +0000
Message-ID: <50851.c440399483@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440399483
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this trying to build on nixos-18.09 with sandboxing:
```shell
/build/mindforger_1.48.2/deps/discount /build/mindforger_1.48.2
configure requires a functional version of tr
./configure.sh: ./configure.inc: line 107: 5: Bad file descriptor
```

with `tr` 8.29 being part of my build env
