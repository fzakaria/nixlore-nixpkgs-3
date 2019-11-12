From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-udeps: init at 0.1.5
Date: Tue, 12 Nov 2019 11:02:26 +0000
Message-ID: <73259.r315452127@nixpkgs.nixlore.dev>
In-Reply-To: <73259@nixpkgs.nixlore.dev>
References: <73259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73259#pullrequestreview-315452127
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this on NixOS and it worked fine as long as I was using `rustup default nightly`; with stable, I got:

```
error: the option `Z` is only accepted on the nightly compiler
```

Reviewed-by: ivan <ivan@users.noreply.github.com>
