From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Fri, 27 Apr 2018 13:05:16 +0000
Message-ID: <39476.c384964113@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384964113
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamtulinius The build takes (took) 10 hours because the farm is busy. If it wasn't that build, something else would be taking probably the same time. You do have the freedom to follow a branch that requires less of the binary cache to be ready, say nixos-18.03-small, or even not care about the binary cache at all, say release-18.03. If we security patch something else far down the dependency chain we'd have to rebuild _everything_ anyway and 10 hours would seem like a breeze.

A general discussion on what limits are acceptable and for which kind of release set should probably go elsewhere.
