From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] half: 1.12.0 -> 2.1.0
Date: Thu, 19 Mar 2020 03:04:39 +0000
Message-ID: <82899.r377393218@nixpkgs.nixlore.dev>
In-Reply-To: <82899@nixpkgs.nixlore.dev>
References: <82899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82899#pullrequestreview-377393218
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only seems to be exporting the include dir

```
$ tree -L 3 ./results/half
./results/half
├── include
│   └── half.hpp
└── share
    └── doc
        ├── ChangeLog.txt
        ├── LICENSE.txt
        └── README.txt
```
unless this is just a "header only" library, then LGTM
