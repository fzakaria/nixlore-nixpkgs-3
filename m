From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark packages as broken when their dependencies cannot be met (was font-lock-plus missing from emacsPackages)
Date: Wed, 18 Oct 2017 14:07:59 +0000
Message-ID: <30532.c337603209@nixpkgs.nixlore.dev>
In-Reply-To: <30532@nixpkgs.nixlore.dev>
References: <30532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30532#issuecomment-337603209
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds it was introduced in https://github.com/NixOS/nixpkgs/pull/30313 and is due to new MELPA's policy to no longer provide packages that are hosted on the Emacs wiki, with `font-lock-plus` being one of those. See [the upstream discussion](https://github.com/melpa/melpa/pull/5008).
