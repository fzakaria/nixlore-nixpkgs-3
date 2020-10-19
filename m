From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 19 Oct 2020 15:32:27 +0000
Message-ID: <49403.c712248049@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-712248049
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to my latest work in this area.

The current `qemu_test` size is now ~~340.9M~~ 338.7M down from 641.M before this PR. I'll look into reducing the size of qemu closure further now.
