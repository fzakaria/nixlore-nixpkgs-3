From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Fri, 21 Jul 2017 15:54:09 +0000
Message-ID: <27533.c317038898@nixpkgs.nixlore.dev>
In-Reply-To: <27533@nixpkgs.nixlore.dev>
References: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533#issuecomment-317038898
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably worth for the abstraction since there's also the `-j $NIX_BUILD_CORES` that could be de-duplicated.
