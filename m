From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: disable brltty support for the NixOS test runner
Date: Mon, 14 Dec 2026 22:27:23 +0000
Message-ID: <602486.c7715998521@nixpkgs.nixlore.dev>
In-Reply-To: <602486@nixpkgs.nixlore.dev>
References: <602486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602486#issuecomment-7715998521
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not used in the qemu-test variant, it seems good to me to remove the brltty input. Having BRLTTY functionality in the qemu_full and other variants is a good thing, but slowing down the PR review process is not.
