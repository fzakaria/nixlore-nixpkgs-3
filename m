From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: language-c: add hack to deal with _Float128 in glibc
Date: Sat, 11 Nov 2017 16:53:08 +0000
Message-ID: <31498.c343678055@nixpkgs.nixlore.dev>
In-Reply-To: <31498@nixpkgs.nixlore.dev>
References: <31498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31498#issuecomment-343678055
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti that should fix the broken packages, but the incompatibility is between the current versions of `language-c` and `glibc` in nixpkgs.  That was my reasoning for making it global, but your fix looks good.
