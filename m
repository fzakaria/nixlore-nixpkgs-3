From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.39 -> 1.40
Date: Tue, 24 Dec 2019 11:40:23 +0000
Message-ID: <76100.c568731369@nixpkgs.nixlore.dev>
In-Reply-To: <76100@nixpkgs.nixlore.dev>
References: <76100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76100#issuecomment-568731369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am about to build fd on aarch64-linux and x86_64-linux.
We also need a macOS build. @alyssais @grahamc or @LnL7 could either of you run:

```
$ nix-review pr -p fd 76100
```

Our firefox/thunderbird build is still based on the old rustc version.
