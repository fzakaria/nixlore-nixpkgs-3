From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix help2man.postInstall syntax error under cygwin.
Date: Thu, 15 Nov 2018 16:38:39 +0000
Message-ID: <49836.c439105165@nixpkgs.nixlore.dev>
In-Reply-To: <49836@nixpkgs.nixlore.dev>
References: <49836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49836#issuecomment-439105165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49836&attempt_id=897781e0-fde3-4f26-ac6c-9f00ffd2d03d)

Attempted: help2man

Partial log (click to expand)
```
these paths will be fetched (0.13 MiB download, 0.49 MiB unpacked):
  /nix/store/hj9lgyvkg1lcijxzkp0fd9grjhak4072-perl5.28.0-gettext-1.07
  /nix/store/y9w4g4i8j8zzk953gzf3arn564vy04ph-help2man-1.47.7
copying path '/nix/store/hj9lgyvkg1lcijxzkp0fd9grjhak4072-perl5.28.0-gettext-1.07' from 'https://cache.nixos.org'...
copying path '/nix/store/y9w4g4i8j8zzk953gzf3arn564vy04ph-help2man-1.47.7' from 'https://cache.nixos.org'...
/nix/store/y9w4g4i8j8zzk953gzf3arn564vy04ph-help2man-1.47.7
```
