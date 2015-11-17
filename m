From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Tue, 17 Nov 2015 17:31:49 +0000
Message-ID: <10820.c157445585@nixpkgs.nixlore.dev>
In-Reply-To: <10820@nixpkgs.nixlore.dev>
References: <10820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10820#issuecomment-157445585
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any of those places seem fine to me. What  matters is that the patch is retrieved with `fetchurl` rather than being checked into the repository.
