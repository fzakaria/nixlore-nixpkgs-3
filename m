From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 19 Apr 2020 21:24:06 +0000
Message-ID: <62314.r396063631@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#pullrequestreview-396063631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I re-checked the diff, builds on x86_64 (once), building and running a trivial hello-world program.  Even `ghdl-llvm` built for me :shrug: _On i686 all fails in `gnat6` step already, but that doesn't seem interesting._

In any case I believe this should get merged in some form; to me it seems OK as-is.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
