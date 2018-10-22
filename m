From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 23:01:54 +0000
Message-ID: <48733.c432021461@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-432021461
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat For future reference, it looks like `--build-id=sha1` just adds a section with a sha1sum of the other elf sections, so it should be deterministic if the rest of the build is deterministic:

https://sourceware.org/binutils/docs-2.31/ld/Options.html#Options
