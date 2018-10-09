From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: fetch src from HTTPS instead of SSH
Date: Tue, 09 Oct 2018 17:03:35 +0000
Message-ID: <48110.c428271598@nixpkgs.nixlore.dev>
In-Reply-To: <48110@nixpkgs.nixlore.dev>
References: <48110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48110#issuecomment-428271598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48110&attempt_id=8ea1f273-9fad-47ee-b720-c48a32ca9469)

Attempted: f2fs-tools

Partial log (click to expand)
```
these paths will be fetched (0.27 MiB download, 1.11 MiB unpacked):
  /nix/store/gd1929bqhz5i38njy6gwfn9d7g8qs78p-f2fs-tools-1.11.0
  /nix/store/z7fhjbqy7zc8byz2v2rd5kl7b9k407dk-libselinux-2.7
copying path '/nix/store/z7fhjbqy7zc8byz2v2rd5kl7b9k407dk-libselinux-2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/gd1929bqhz5i38njy6gwfn9d7g8qs78p-f2fs-tools-1.11.0' from 'https://cache.nixos.org'...
/nix/store/gd1929bqhz5i38njy6gwfn9d7g8qs78p-f2fs-tools-1.11.0
```
