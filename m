From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd: Add support for meson options
Date: Sat, 16 May 2020 13:28:03 +0000
Message-ID: <87940.c629645759@nixpkgs.nixlore.dev>
In-Reply-To: <87940@nixpkgs.nixlore.dev>
References: <87940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87940#issuecomment-629645759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were several threads discussing whether this is something we should do, as opposed to providing a reasonable defaults and having people who want to change them use the standard mechanisms for overriding derivations (`overrideAttrs`). The main question is whether this is something large enough fraction of users will want to justify the added maintenance burden (expression harder to read, the option list getting out of sync with upstream…).

Cannot find them at the moment.

Edit: https://github.com/NixOS/nixpkgs/pull/51766#pullrequestreview-182993881
