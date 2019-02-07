From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 07 Feb 2019 13:54:02 +0000
Message-ID: <54306.c461427452@nixpkgs.nixlore.dev>
In-Reply-To: <54306@nixpkgs.nixlore.dev>
References: <54306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54306#issuecomment-461427452
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like singular puts its headers in a weird location now, which also breaks sage. Not sure why.

It is a staging-only problem:
https://hydra.nixos.org/job/nixpkgs/staging-next/sage.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/staging/sage.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/trunks/sage.x86_64-linux

https://hydra.nixos.org/api/scmdiff?rev2=379c3899a59df74a2359b34f80604416a25bae05&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&type=git&branch=&rev1=ab8e72b7bb24d73a588d9783240a1d0154a50ff7 — singular doesn't seem to be mentioned in the diff…
