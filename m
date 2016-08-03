From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid ELF header
Date: Wed, 03 Aug 2016 05:53:49 +0000
Message-ID: <17463.c237148727@nixpkgs.nixlore.dev>
In-Reply-To: <17463@nixpkgs.nixlore.dev>
References: <17463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17463#issuecomment-237148727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can’t upgrade with `nix-env --upgrade`. When I do, it says:

```
curl: error while loading shared libraries: /nix/store/sfypzdarn7pbmvqhw1vh4d73fl37j2qr-openssl-1.0.2h/lib/libssl.so.1.0.0: invalid ELF header
```

which is, the same path from above.

Is there a way to nuke that path safely, and maybe make the system use a working openssl installation?
