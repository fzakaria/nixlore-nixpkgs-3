From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Sat, 01 Oct 2016 05:47:40 +0000
Message-ID: <18142.c250894363@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-250894363
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update:
- rebase on master to fix conflicts
- include samba test

@edolstra

Asking again as you might have missed my previous comment.

What about making changes so `<nixpkgs/nixos>` exposes its `lib`. As a result tests could be called with something like with `import <nixpkgs/nixos> {}; lib.callTest ./some-test.nix`?
Would you approve such changes?
