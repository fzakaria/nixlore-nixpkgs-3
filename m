From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: 120.2.2 -> 120.4.1
Date: Sat, 21 Mar 2020 09:41:21 +0000
Message-ID: <83022.c602020101@nixpkgs.nixlore.dev>
In-Reply-To: <83022@nixpkgs.nixlore.dev>
References: <83022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83022#issuecomment-602020101
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is getting confusing. I removed my `~/.simutrans` directory, but running `result/bin/simutrans` still works for me.

The startup script always sets `use_workdir`, so I do not understand why the work directory is `/nix/store/1vic2mmap93ahpmq5h957ddi3abwjmi1-simutrans-120.4.1/bin/` in your log.

Can you post the content of `/nix/store/rhfdrmv5z8w1gy7dzwbpmqwx14yg6p74-simutrans-120.4.1/bin/simutrans`? What hapens if you run that? How are you building simutrans? `nix-build . -A simutrans` ?
