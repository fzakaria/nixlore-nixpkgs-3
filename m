From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Fri, 22 Sep 2017 19:59:29 +0000
Message-ID: <28459.c331546412@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-331546412
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the same error as mentioned by @MP2E . 

I'm currently looking at https://github.com/rust-lang/cargo/pull/2857 and https://github.com/rust-lang/cargo/pull/2811 to see if I can improve the whole cargo fetch procedure. 

This should also get rid of the warning we currently see:
```
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
```
