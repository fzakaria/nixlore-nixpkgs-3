From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrb5: fix issue #16161.
Date: Fri, 20 Jan 2017 09:29:51 +0000
Message-ID: <21987.c274022408@nixpkgs.nixlore.dev>
In-Reply-To: <21987@nixpkgs.nixlore.dev>
References: <21987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21987#issuecomment-274022408
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: we do not pass `tcl` from Nix and `configure` finds it in `/usr/` on non-NixOS systems with sandboxing disabled.
