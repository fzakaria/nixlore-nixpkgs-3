From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Sat, 13 Apr 2019 21:05:25 +0000
Message-ID: <56555.c482886949@nixpkgs.nixlore.dev>
In-Reply-To: <56555@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#issuecomment-482886949
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sunfishcode @pchickey  Could you review that this packaging makes sense? Mostly whether wasilibc package is set up correctly

Also, is there an official triple for wasi? I am trying ```wasm32-unknown-wasi``` but getting lots of error like:

```
  checking host system type... Invalid configuration `wasm32-unknown-wasi': system `wasi' not recognized
```

in autoconf configs.
