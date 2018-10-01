From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: building timed out after 36000 seconds
Date: Mon, 01 Oct 2018 16:50:59 +0000
Message-ID: <47394.c425980193@nixpkgs.nixlore.dev>
In-Reply-To: <47394@nixpkgs.nixlore.dev>
References: <47394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47394#issuecomment-425980193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.  I think I restarted chromium on 18.03 a couple days ago, but let's try again.

BTW, hydra deduplicates build steps (in all cases I inspected), so building twice the same thing in parallel shouldn't happen.
