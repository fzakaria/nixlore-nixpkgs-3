From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: document ways of obtaining source hashes
Date: Fri, 11 Jan 2019 05:49:55 +0000
Message-ID: <53785.c453386322@nixpkgs.nixlore.dev>
In-Reply-To: <53785@nixpkgs.nixlore.dev>
References: <53785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53785#issuecomment-453386322
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically speaking, there is a one more crazy-ish way of obtaining hashes that I sometimes use: fake hashes + Ctrl-c + copy the URL from the progress output + `nix-prefetch-…`

This way I do get the exact URL for free, but TLS is checked and the file is only downloaded once.
