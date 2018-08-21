From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono5.x: mark mono >= 5 broken on aarch64
Date: Tue, 21 Aug 2018 19:13:27 +0000
Message-ID: <45436.c414789524@nixpkgs.nixlore.dev>
In-Reply-To: <45436@nixpkgs.nixlore.dev>
References: <45436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45436#issuecomment-414789524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45436&attempt_id=1725ff27-f6c0-4112-8c9c-f857f6dfc869)

Attempted: mono5

Partial log (click to expand)
```
these paths will be fetched (114.36 MiB download, 436.50 MiB unpacked):
  /nix/store/2ddb6dsb8z88lq1g62652hhppqj6nhlv-libexif-0.6.21
  /nix/store/dggg6rdrn631lirhh6260sqsysw114yr-mono-5.8.0.108
  /nix/store/v761ia19i3mdyfqfp4lhrk528lvr91xw-libgdiplus-2.10.9
copying path '/nix/store/2ddb6dsb8z88lq1g62652hhppqj6nhlv-libexif-0.6.21' from 'https://cache.nixos.org'...
copying path '/nix/store/v761ia19i3mdyfqfp4lhrk528lvr91xw-libgdiplus-2.10.9' from 'https://cache.nixos.org'...
copying path '/nix/store/dggg6rdrn631lirhh6260sqsysw114yr-mono-5.8.0.108' from 'https://cache.nixos.org'...
/nix/store/dggg6rdrn631lirhh6260sqsysw114yr-mono-5.8.0.108
```
