From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: Use absolute shared library paths
Date: Fri, 22 Jan 2016 22:12:07 +0000
Message-ID: <12558.c174069530@nixpkgs.nixlore.dev>
In-Reply-To: <12558@nixpkgs.nixlore.dev>
References: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558#issuecomment-174069530
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: A package that is not yet in `<nixpkgs>`, but will end up there soon (libblockdev). This is less about a specific package but more of a generic fix to avoid ugly hacks with `LD_LIBRARY_PATH` or even postprocessing using `sed`.
