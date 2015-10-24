From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unzip: appears broken on unstable
Date: Sat, 24 Oct 2015 23:20:51 +0000
Message-ID: <10585.c150869875@nixpkgs.nixlore.dev>
In-Reply-To: <10585@nixpkgs.nixlore.dev>
References: <10585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10585#issuecomment-150869875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work fine for me. I assume it's x86_64-linux &ndash; can you run `nix-store --verify-path /nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0`?

Or maybe a more certain method, I get:

```
$ nix-hash /nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0
ab481347dd53e6edc13f795cb987ac87
```
