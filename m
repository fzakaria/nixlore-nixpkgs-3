From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Thu, 02 Jul 2020 18:34:46 +0000
Message-ID: <84816.c653161582@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#issuecomment-653161582
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to work for me. NixOS unstable, sway 1.4, 

```
nix shell github:FlorianFranzen/nixpkgs/texmacs#texmacs -c texmacs
```

Opens a window with TexMacs, all the editing works. However, for some reason it shows

> Welcome to GNU TeXmacs 1.99.12

Which doesn't seem to match the version in the PR's title.
