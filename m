From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypi2nix: No module named 'pkg_resources'
Date: Thu, 09 Mar 2017 09:38:43 +0000
Message-ID: <23656.c285302449@nixpkgs.nixlore.dev>
In-Reply-To: <23656@nixpkgs.nixlore.dev>
References: <23656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23656#issuecomment-285302449
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried the following and I don't see the issue:
```
git clone https://github.com/garbas/pypi2nix.git
cd pypi2nix
nix-build shell.nix
./result/bin/pypi2nix
```

As for the issue tracker, the reason I chose nixpkgs over pypi2nix is that the problem looks like packaging error rather than programming one.
