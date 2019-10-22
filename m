From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipv6calc: 2.1.1 -> 2.2.0
Date: Tue, 22 Oct 2019 12:21:10 +0000
Message-ID: <71630.r305159601@nixpkgs.nixlore.dev>
In-Reply-To: <71630@nixpkgs.nixlore.dev>
References: <71630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71630#pullrequestreview-305159601
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Small issue with the man pages location here. I'm on it.

```console
$ tree results/ipv6calc
results/ipv6calc
├── bin
│   ├── ipv6calc
│   ├── ipv6loganon
│   ├── ipv6logconv
│   └── ipv6logstats
├── lib
│   ├── libipv6calc_db_wrapper.so.2.2.0
│   └── libipv6calc.so.2.2.0
├── nix
│   └── store
│       └── ma5nxwgim6m379w14ck54alk4ddnzn7x-ipv6calc-2.2.0
│           └── share
│               └── man
│                   └── man8
│                       ├── ipv6calc.8
│                       ├── ipv6loganon.8
│                       ├── ipv6logconv.8
│                       └── ipv6logstats.8
```
