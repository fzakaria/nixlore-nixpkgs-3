From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: split output into out, bdf, otb
Date: Sun, 16 Feb 2020 00:57:51 +0000
Message-ID: <80220.r359374106@nixpkgs.nixlore.dev>
In-Reply-To: <80220@nixpkgs.nixlore.dev>
References: <80220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80220#pullrequestreview-359374106
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the .out outputs look very different:
```
[16:56:11] jon@jon-desktop /home/jon/projects/nixpkgs (bump-vector)
$ tree ./result
./result
└── share
    └── fonts
        ├── bdf
        │   └── siji.bdf
        └── pcf
            └── siji.pcf
```
PR:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-80220]$ tree ./results/siji
./results/siji
└── share
    └── fonts
        └── misc
            ├── fonts.dir
            └── siji.pcf.gz

3 directories, 2 files
```
