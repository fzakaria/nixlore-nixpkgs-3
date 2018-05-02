From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.1 -> 8.0.2
Date: Wed, 02 May 2018 23:30:21 +0000
Message-ID: <39895.c386152237@nixpkgs.nixlore.dev>
In-Reply-To: <39895@nixpkgs.nixlore.dev>
References: <39895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39895#issuecomment-386152237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39895&attempt_id=b5206feb-64e9-4eff-8b48-33f23a35503c)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2...
moving /nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/sbin/* to /nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2/bin
running install tests
Groonga 8.0.2 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/av4a5br78r73h7r6mlbqg3zxi9lksskq-groonga-8.0.2' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/dc0zpdsiy0ck1rfhqn2wiyz2gkhqjpkj-kytea-0.4.7/lib/pkgconfig:/nix/store/bskrr796ridvpsv49swrk8vxlmk4wpr6-libedit-20170329-3.1-dev/lib/pkgconfig:/nix/store/iljl2gmdhgx9m8dxj93jzrmm0c103ppv-ncurses-6.1-dev/lib/pkgconfig'>
```
