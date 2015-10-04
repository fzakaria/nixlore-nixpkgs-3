From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add debug builds support
Date: Sun, 04 Oct 2015 01:03:21 +0000
Message-ID: <10202.c145303857@nixpkgs.nixlore.dev>
In-Reply-To: <10202@nixpkgs.nixlore.dev>
References: <10202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10202#issuecomment-145303857
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks you for the answer! I haven't known about the costs -- it's indeed better to do this on per-package basis is such problems arise. I've tried the flag for the LLVM -- I see nothing in the `-debug` output however except an empty `/lib/debug` -- I suppose for some reason debugging symbols have been stripped during the build process.
