From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Live environment with nix store included in initrd
Date: Tue, 12 Apr 2016 15:09:39 +0000
Message-ID: <14538.c208954531@nixpkgs.nixlore.dev>
In-Reply-To: <14538@nixpkgs.nixlore.dev>
References: <14538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14538#issuecomment-208954531
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some simple testing using the iPXE that is built into QEMU (see https://github.com/nshalman/nixpkgs/commit/e850edb7f88fbfa150e174026e1165b7ac8e439a) and it appears to work just fine.

@bobvanderlinden please confirm that it works for you as my example demonstrates.
