From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable failing test w/musl for now
Date: Thu, 03 May 2018 20:36:37 +0000
Message-ID: <39945.c386428431@nixpkgs.nixlore.dev>
In-Reply-To: <39945@nixpkgs.nixlore.dev>
References: <39945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39945#issuecomment-386428431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39945&attempt_id=e97015ed-d376-4d8c-9c93-ce0a139ac8fc)

Attempted: git

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/jfasr8z4n7wh4cnq8zga9r8cfkyqrn6c.narinfo': HTTP error 504 (curl error: No error); retrying in 5166 ms
warning: unable to download 'https://cache.nixos.org/nlcs4r6whq0cv7lx6n783qbx466fswc5.narinfo': HTTP error 504 (curl error: No error); retrying in 4947 ms
warning: unable to download 'https://cache.nixos.org/85hyv7m2h05rs47xcmv1l2f749vhg51h.narinfo': HTTP error 504 (curl error: No error); retrying in 8160 ms
warning: unable to download 'https://cache.nixos.org/jfasr8z4n7wh4cnq8zga9r8cfkyqrn6c.narinfo': HTTP error 504 (curl error: No error); retrying in 8335 ms
warning: unable to download 'https://cache.nixos.org/nlcs4r6whq0cv7lx6n783qbx466fswc5.narinfo': HTTP error 504 (curl error: No error); retrying in 11234 ms
warning: unable to download 'https://cache.nixos.org/85hyv7m2h05rs47xcmv1l2f749vhg51h.narinfo': HTTP error 504 (curl error: No error); retrying in 17221 ms
warning: unable to download 'https://cache.nixos.org/jfasr8z4n7wh4cnq8zga9r8cfkyqrn6c.narinfo': HTTP error 504 (curl error: No error); retrying in 17844 ms
warning: unable to download 'https://cache.nixos.org/nlcs4r6whq0cv7lx6n783qbx466fswc5.narinfo': HTTP error 504 (curl error: No error); retrying in 22263 ms
error (ignored): unable to download 'https://cache.nixos.org/jfasr8z4n7wh4cnq8zga9r8cfkyqrn6c.narinfo': HTTP error 504 (curl error: No error)
error: unexpected end-of-file
```
