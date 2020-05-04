From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Mon, 04 May 2020 13:42:05 +0000
Message-ID: <84826.c623471520@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-623471520
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For go2nix that might make sense, but with the advent of Go modules (previously known as vgo) that's no longer the case.

Why not? What has changed information wise? I had a look at your `vgo2nix` and the `go.sum` there still contains the information that is needed. repo or go path, ref and rev. All that's needed for `builtins.fetchGit`.
