From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: give output a nicer name
Date: Thu, 01 Jan 2015 14:40:23 +0000
Message-ID: <5521.c68488048@nixpkgs.nixlore.dev>
In-Reply-To: <5521@nixpkgs.nixlore.dev>
References: <5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5521#issuecomment-68488048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I tested this by building proot, but it does **not** work (and it builds on master).
- Dependency on nix-1.8 seems fine for master now, although we might prefer to keep that requirement only for fetchgit ATM (not whole nixpkgs).
- It might be nice to extend the name by a dash and the first few characters from `rev`.
