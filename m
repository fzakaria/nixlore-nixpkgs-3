From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma: 5.10.5 -> 5.11.1
Date: Wed, 18 Oct 2017 10:15:41 +0000
Message-ID: <30305.c337539258@nixpkgs.nixlore.dev>
In-Reply-To: <30305@nixpkgs.nixlore.dev>
References: <30305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30305#issuecomment-337539258
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR to plasma 5.11.1.
Also applied a commit from @bkchr that disables the gold linker for all things Qt.

This fixes linker errors with `plasma-integration` after `qtuickcontrols2` was added as a dependency.
Presumably fixes some other packages too.

Rebased PR on `master`.
