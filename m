From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Fri, 09 Jan 2015 19:44:39 +0000
Message-ID: <5676.c69387736@nixpkgs.nixlore.dev>
In-Reply-To: <5676@nixpkgs.nixlore.dev>
References: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676#issuecomment-69387736
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the only packages that have this type of assertion are `glibc`, `glib`, `guile-lib`, and `gcl`.

I think glibc uses gcc-specific extensions, but I don't know about the others.
