From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: backport updates and proper sandbox shell configuration
Date: Tue, 13 Mar 2018 18:08:45 +0000
Message-ID: <36919.c372764029@nixpkgs.nixlore.dev>
In-Reply-To: <36919@nixpkgs.nixlore.dev>
References: <36919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36919#issuecomment-372764029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36919&attempt_id=c0f85b0c-50b0-4034-ac35-0f785258b14c)

Attempted: nixStable2

The following builds were skipped because they don't evaluate on x86_64-darwin: busybox

Partial log (click to expand)
```
these paths will be fetched (1.24 MiB download, 6.07 MiB unpacked):
  /nix/store/9ygr02kjqjz3j8a293dzvw40csgy1rlp-nix-2.0-man
  /nix/store/sxj75amh3cpwnhczzn9mkggcjjc9x93h-nix-2.0
copying path '/nix/store/9ygr02kjqjz3j8a293dzvw40csgy1rlp-nix-2.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sxj75amh3cpwnhczzn9mkggcjjc9x93h-nix-2.0' from 'https://cache.nixos.org'...
/nix/store/sxj75amh3cpwnhczzn9mkggcjjc9x93h-nix-2.0
```
