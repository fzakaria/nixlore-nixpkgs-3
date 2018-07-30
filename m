From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use the default for NIX_CXXSTDLIB_COMPILE even if defined (but empty).
Date: Mon, 30 Jul 2018 16:57:24 +0000
Message-ID: <44221.c408935044@nixpkgs.nixlore.dev>
In-Reply-To: <44221@nixpkgs.nixlore.dev>
References: <44221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44221#issuecomment-408935044
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. This definitely was a bug where the default was not getting pulled in correctly.

Credits to @uri-canva as well for catching this in #41589. I meant to mention to split this out to another PR but forgot about that part.
