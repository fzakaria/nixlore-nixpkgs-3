From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 00:18:37 +0000
Message-ID: <37819.c376015736@nixpkgs.nixlore.dev>
In-Reply-To: <37819@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#issuecomment-376015736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37819&attempt_id=3061dfa4-e511-4581-b6ff-a9d385caf845)

Attempted: netcat-openbsd

Partial log (click to expand)
```
these paths will be fetched (0.16 MiB download, 0.39 MiB unpacked):
  /nix/store/9wvmynhx9hvldvfhgh1jmlafqfig448c-libbsd-0.8.7
  /nix/store/c8gd9wm73zippb77qzn55mfbcrhybpzw-netcat-openbsd-1.187
copying path '/nix/store/9wvmynhx9hvldvfhgh1jmlafqfig448c-libbsd-0.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/c8gd9wm73zippb77qzn55mfbcrhybpzw-netcat-openbsd-1.187' from 'https://cache.nixos.org'...
/nix/store/c8gd9wm73zippb77qzn55mfbcrhybpzw-netcat-openbsd-1.187
```
