From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.fido2 doesn't build
Date: Mon, 02 Dec 2019 04:45:20 +0000
Message-ID: <74805.c560227606@nixpkgs.nixlore.dev>
In-Reply-To: <74805@nixpkgs.nixlore.dev>
References: <74805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74805#issuecomment-560227606
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that bump to 0.8.1 fixes the build. (However we have 0.7.3 already in master, so the change from 40ecc83 does not apply cleanly).

I sent the PR in https://github.com/NixOS/nixpkgs/pull/74816 where I also add myself as a maintainer.
