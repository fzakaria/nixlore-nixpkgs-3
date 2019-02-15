From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.2.0 -> 7.3.0
Date: Fri, 15 Feb 2019 12:12:36 +0000
Message-ID: <55731.c464026599@nixpkgs.nixlore.dev>
In-Reply-To: <55731@nixpkgs.nixlore.dev>
References: <55731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55731#issuecomment-464026599
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the timeouts are gone but it's the same Darwin error again: 

```
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  [16/-1] unexpected return value from ssl handshake -9808
```
