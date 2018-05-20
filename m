From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get ghcjs-ng building on macos
Date: Sun, 20 May 2018 01:13:04 +0000
Message-ID: <40788.c390448456@nixpkgs.nixlore.dev>
In-Reply-To: <40788@nixpkgs.nixlore.dev>
References: <40788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40788#issuecomment-390448456
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just fix whatever part of GHCJS needs to use `$CC` instead, as it almost certainly would work with clang.
