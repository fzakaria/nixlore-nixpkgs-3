From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: fetch src from HTTPS instead of SSH
Date: Tue, 09 Oct 2018 16:48:46 +0000
Message-ID: <48110.c428266603@nixpkgs.nixlore.dev>
In-Reply-To: <48110@nixpkgs.nixlore.dev>
References: <48110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48110#issuecomment-428266603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48110&attempt_id=48cfb542-0a34-4b7a-9665-7dc96e1aaebc)

Attempted: f2fs-tools

Partial log (click to expand)
```
these paths will be fetched (0.26 MiB download, 1.17 MiB unpacked):
  /nix/store/124zbqykjp7q2hk78r40x7zw2sq62fpz-f2fs-tools-1.11.0
  /nix/store/5c1m9wfwl7smm0xv9m4496m7nfy4gb0f-libselinux-2.7
copying path '/nix/store/5c1m9wfwl7smm0xv9m4496m7nfy4gb0f-libselinux-2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/124zbqykjp7q2hk78r40x7zw2sq62fpz-f2fs-tools-1.11.0' from 'https://cache.nixos.org'...
/nix/store/124zbqykjp7q2hk78r40x7zw2sq62fpz-f2fs-tools-1.11.0
```
