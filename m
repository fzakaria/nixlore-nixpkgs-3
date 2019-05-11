From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 2018-09-30 -> 2019-05-03
Date: Sat, 11 May 2019 15:32:46 +0000
Message-ID: <61283.c491520884@nixpkgs.nixlore.dev>
In-Reply-To: <61283@nixpkgs.nixlore.dev>
References: <61283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61283#issuecomment-491520884
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's up with the Darwin failure? It's trying to fetch the lockfile from crates.io now..
```
installing
    Updating crates.io index
error: failed to sync
Caused by:
  failed to load pkg lockfile
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  unexpected return value from ssl handshake -9808; class=Ssl (16)
```
