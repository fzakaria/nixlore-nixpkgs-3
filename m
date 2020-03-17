From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-mpd: init at version 3.0.0
Date: Tue, 17 Mar 2020 22:55:54 +0000
Message-ID: <80000.r376460354@nixpkgs.nixlore.dev>
In-Reply-To: <80000@nixpkgs.nixlore.dev>
References: <80000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80000#pullrequestreview-376460354
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this supposed to be a python package? I don't see any applications being published:

```
$ tree -L 3 ./results/mopidy-mpd
./results/mopidy-mpd
├── lib
│   └── python3.7
│       └── site-packages
└── nix-support
    └── propagated-build-inputs
```
