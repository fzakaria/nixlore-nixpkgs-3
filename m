From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 09:14:29 +0000
Message-ID: <35680.c368801267@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368801267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=af2239c6-fa24-45e7-851f-333387bd6305)

Partial log (click to expand)
```
cannot build derivation '/nix/store/s1gnm3907ns88mcbv67kv7lgyl2pzdj9-jq-1.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1gxc56l04pnim4a7bh4nf77a8iwfcpyw-python3.6-aiohttp-cors-0.6.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/2sp5ff4711vbqd1xsazg8a9ldipn6yqq-python3.6-pytest-aiohttp-0.3.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jhwxaghkkcgx4ha8rmy6hi6c0lpxiwj1-python3.6-urllib3-1.22.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/5jssgmnj43skpylv4yflic6jz9f0bwds-python3.6-requests-2.18.4.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/idnw9gr469lf3mqkl0ikxbryb6gvhg11-yq-2.4.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rr5qz69h4by7kwpnizxkdsr9ypwc0x3d-python3.6-astral-1.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/p1sg3iayxfhvhaplxqrvjwrarzka7nlr-python3.6-requests-mock-1.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/71sky0rai2ghvjdd0k18r3m1dgw5891h-homeassistant-0.63.3.drv': 29 dependencies couldn't be built
error: build of '/nix/store/71sky0rai2ghvjdd0k18r3m1dgw5891h-homeassistant-0.63.3.drv', '/nix/store/b8yndw2ksv9rpydbm383v48qwy5qn8zi-awscli-1.14.47.drv', '/nix/store/fz3x7lxyvar7pqh2g251mf3gbk9nqlyx-python-2.7.14.drv', '/nix/store/idnw9gr469lf3mqkl0ikxbryb6gvhg11-yq-2.4.1.drv' failed
```
