From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: 1.16.3 -> 1.17.0
Date: Mon, 21 Oct 2019 20:44:09 +0000
Message-ID: <71555.r304838637@nixpkgs.nixlore.dev>
In-Reply-To: <71555@nixpkgs.nixlore.dev>
References: <71555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71555#pullrequestreview-304838637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-revieww` passes on NixOS
diff LGTM

output seems weird, but it matches master.... so it's not a regression

```
[nix-shell:~/.cache/nix-review/pr-71555]$ tree ./results/tridactyl-native/
./results/tridactyl-native/
├── lib
│   └── mozilla
│       └── native-messaging-hosts
│           └── tridactyl.json
└── share
    └── tridactyl
        └── native_main.py

5 directories, 2 files
```
```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71555
1 package were build:
tridactyl-native
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
