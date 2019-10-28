From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums: 0.3.5 -> 0.4.0
Date: Mon, 28 Oct 2019 05:22:25 +0000
Message-ID: <72127.r307645905@nixpkgs.nixlore.dev>
In-Reply-To: <72127@nixpkgs.nixlore.dev>
References: <72127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72127#pullrequestreview-307645905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this right? this doesn't seem like the correct install paths:

```
[nix-shell:/home/jon/.cache/nix-review/pr-72127]$ tree ./results/avldrums-lv2
./results/avldrums-lv2
└── lib
    └── lv2
        └── avldrums.lv2
            ├── avldrums.so
            ├── avldrums.ttl
            ├── avldrumsUI_gl.so
            ├── Black_Pearl_4_LV2.sf2
            ├── manifest.ttl
            └── Red_Zeppelin_4_LV2.sf2
```
