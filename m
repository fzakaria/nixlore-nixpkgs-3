From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-*: Expose the version of GHC used
Date: Sat, 29 Sep 2018 22:16:49 +0000
Message-ID: <47487.c425679037@nixpkgs.nixlore.dev>
In-Reply-To: <47487@nixpkgs.nixlore.dev>
References: <47487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47487#issuecomment-425679037
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and linking its library component for the early compiler stages

Huh? Not in 8.2 /  8.4. These versions brought the GHC source in-tree as a submodule and builds the GHC modules it uses itself. I believe you could *literally* build GHCJS 8.4 with GHC 8.2 right now, if you worked out a couple bugs, and you would get actual GHC 8.4 behavior.
