From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix vulkan icd filename
Date: Tue, 05 May 2020 04:33:00 +0000
Message-ID: <86834.c623851851@nixpkgs.nixlore.dev>
In-Reply-To: <86834@nixpkgs.nixlore.dev>
References: <86834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86834#issuecomment-623851851
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯  tree /nix/store/7gzpbpxx607s2avdxfmly880w1rqgifk-nvidia-x11-440.82-5.6.10/share/vulkan
/nix/store/7gzpbpxx607s2avdxfmly880w1rqgifk-nvidia-x11-440.82-5.6.10/share/vulkan
├── icd.d
│   └── nvidia_icd.x86_64.json
└── implicit_layer.d
    └── nvidia_layers.json

2 directories, 2 files
```
