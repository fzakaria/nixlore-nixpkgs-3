From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: doCheck: add the special case of 'buildPython*'
Date: Wed, 13 Feb 2019 16:24:58 +0000
Message-ID: <55541.c463265408@nixpkgs.nixlore.dev>
In-Reply-To: <55541@nixpkgs.nixlore.dev>
References: <55541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55541#issuecomment-463265408
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh For deep understanding this is the right harder approach, but this 'look yourself for special cases' approach makes documentation way harder and sometimes not useful for users and casual contributor. So I thought simple notes are a way to bridge manual together for the reader. 

AFAIK this `doCheck` Python special case and cross-compilation special case are the only two major special cases. Maybe then since cross-compilation has its own `Chapter 5. Cross-compilation`, it should be removed from `stdenv`? As additional point - anyway, as I look - cross-comp text touched in this PR is not true (https://nixos.org/nixpkgs/manual/#sec-cross-cookbook) cross-comp can run rests if configured right.

I can send PR with this discussed changes.
