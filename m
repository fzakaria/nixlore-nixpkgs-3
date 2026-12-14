From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trgui-ng: Slow and not functional
Date: Mon, 14 Dec 2026 11:27:40 +0000
Message-ID: <515584.c7697225359@nixpkgs.nixlore.dev>
In-Reply-To: <515584@nixpkgs.nixlore.dev>
References: <515584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515584#issuecomment-7697225359
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deadbaed that would be a different issue from this one.

It looks like all that is needed is `wrapGAppsHook` in the package's `nativeBuildInputs` -- feel free to make a PR to fix it.
