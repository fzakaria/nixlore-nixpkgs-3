From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slic3r does not build
Date: Tue, 26 Nov 2019 06:26:29 +0000
Message-ID: <74250.c558480686@nixpkgs.nixlore.dev>
In-Reply-To: <74250@nixpkgs.nixlore.dev>
References: <74250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74250#issuecomment-558480686
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm unsure how to fix. Patch in nixpkgs, even though the problem not due to nix? Or use a non-release version of Slic3r?

I think there are many precedents of `fetchpatch`'ing and upstream commit when there is no release and we only need a small fix. If Slic3r is paying more attention to keeping master branch working than to formally releasing, then I guess unreleased version could also be fine; hopefully the maintainers have some idea.
