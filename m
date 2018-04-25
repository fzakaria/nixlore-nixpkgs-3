From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Wed, 25 Apr 2018 11:16:05 +0000
Message-ID: <39386.c384251369@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-384251369
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

It is amazing that guys from the Dell interested in `fwupd` on NixOS.

---
P.S.
- [x] _(now in upstream)_ ~~package of `fwupd` needs `fwupd.service`.~~
- [x] _(additional)_ ~~on-demand/timer/socket-type service. It does not need to be constantly running.~~

I thought about solving fwupd issues, but I have no hardware that is in firmware repo, to be able to work and test `fwupd`.
