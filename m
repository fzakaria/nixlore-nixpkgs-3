From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.2.0 -> 7.3.0
Date: Thu, 14 Feb 2019 20:25:52 +0000
Message-ID: <55731.c463781109@nixpkgs.nixlore.dev>
In-Reply-To: <55731@nixpkgs.nixlore.dev>
References: <55731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55731#issuecomment-463781109
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error makes me think we were just being haunted by ghosts earlier. But the ghosts may be gone now, so let's see!

```
installing
    Updating registry `https://github.com/rust-lang/crates.io-index`
error: failed to sync
Caused by:
  failed to load pkg lockfile
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  [16/-1] unexpected return value from ssl handshake -9808
```
