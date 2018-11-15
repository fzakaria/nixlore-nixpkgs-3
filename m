From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix help2man.postInstall syntax error under cygwin.
Date: Thu, 15 Nov 2018 16:05:28 +0000
Message-ID: <49836.c439093329@nixpkgs.nixlore.dev>
In-Reply-To: <49836@nixpkgs.nixlore.dev>
References: <49836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49836#issuecomment-439093329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49836&attempt_id=198e140e-011a-41f3-8eb0-aacfdea7c3aa)

Attempted: help2man

Partial log (click to expand)
```
these paths will be fetched (0.14 MiB download, 0.50 MiB unpacked):
  /nix/store/47hsl6skn083xnax4kjz9da2976xz27j-perl5.28.0-gettext-1.07
  /nix/store/h6wipi070dpkajavw7w5xa7bi9y83zq6-help2man-1.47.7
copying path '/nix/store/47hsl6skn083xnax4kjz9da2976xz27j-perl5.28.0-gettext-1.07' from 'https://cache.nixos.org'...
copying path '/nix/store/h6wipi070dpkajavw7w5xa7bi9y83zq6-help2man-1.47.7' from 'https://cache.nixos.org'...
/nix/store/h6wipi070dpkajavw7w5xa7bi9y83zq6-help2man-1.47.7
```
