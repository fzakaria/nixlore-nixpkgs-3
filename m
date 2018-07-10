From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Tue, 10 Jul 2018 11:25:38 +0000
Message-ID: <42885.c403789700@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403789700
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed on `x86_64-linux` because of a time out.

I am not sure why it fails on `aarch64-linux`, but from the log it appears that Gildas' build system incorrectly detects it as 32 bit system. I have no `aarch64-linux` machine so it is difficult to debug.  Can this be removed from the list of supported platforms for this packages?
