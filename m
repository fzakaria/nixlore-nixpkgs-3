From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxinator: 1.1.4 -> 2.0.0
Date: Fri, 01 May 2020 14:54:02 +0000
Message-ID: <86334.c622420163@nixpkgs.nixlore.dev>
In-Reply-To: <86334@nixpkgs.nixlore.dev>
References: <86334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86334#issuecomment-622420163
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar sure, took a stab at it:

```
tree result/share/
result/share/
├── bash-completion
│   └── completions
│       └── tmuxinator.bash
├── fish
│   └── vendor_completions.d
│       └── tmuxinator.fish
└── zsh
    └── site-functions
        └── _tmuxinator

6 directories, 3 files
```

although would greatly appreciate if someone more experienced with Ruby packaging double-checked my approach. I left it as a separate commit for easier review, will squash it once it's greenlit.
