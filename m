From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Thu, 30 Aug 2018 19:43:34 +0000
Message-ID: <43442.c417443677@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-417443677
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reread the description of the flag and I'm not actually sure anymore if it's useful. I mainly tried this out because the build log recommends it for a release build.

```
If you want a release build with all optimizations active (LTO, PGO, etc),
please run ./configure --enable-optimizations
```
