From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-cffi: fix clang build
Date: Mon, 22 Jan 2018 19:53:56 +0000
Message-ID: <34158.c359544847@nixpkgs.nixlore.dev>
In-Reply-To: <34158@nixpkgs.nixlore.dev>
References: <34158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34158#issuecomment-359544847
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Estimating rebuild amount by counting changed Hydra jobs.
   6494 x86_64-darwin
   6896 x86_64-linux
```

I'll merge master into staging so we don't have unnecessary rebuilds.
