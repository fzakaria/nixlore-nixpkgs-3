From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmatrix: 1.1 -> 1.3
Date: Thu, 16 Jan 2020 15:05:20 +0000
Message-ID: <77825.c575193133@nixpkgs.nixlore.dev>
In-Reply-To: <77825@nixpkgs.nixlore.dev>
References: <77825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77825#issuecomment-575193133
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I worked with @eliasrg on adding automatic installation of these completions with CMake (M4444/TMatrix#14, M4444/TMatrix#16, M4444/TMatrix#17); they seem to already be installed in the right places (see https://github.com/M4444/TMatrix/blob/master/CMakeLists.txt#L57-L65)

```
nixpkgs [tmatrix-1.3] $ exa --tree result/
result
├── bin
│  └── tmatrix
└── share
   ├── bash-completion
   │  └── completions
   │     └── tmatrix
   ├── man
   │  └── man6
   │     └── tmatrix.6.gz
   └── zsh
      └── site-functions
         └── _tmatrix
```
