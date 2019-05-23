From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 23 May 2019 01:18:38 +0000
Message-ID: <43795.c495031187@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495031187
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now built `stack` 2.1 and all dependencies, once with `-O0` and once with normal optimisations:

```
25M	/nix/store/10n8c6529yzmf3adzb9532yvgq9xkas8-stack-2.1.0.1/bin/stack
30M	/nix/store/sab07rs5i838kpnrija9i357awrvr9qx-stack-2.1.0.1/bin/stack
```

Looks like `-O` does add a lot to the binary size.
