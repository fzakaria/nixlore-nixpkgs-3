From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: add include for <functional> (#35689)
Date: Tue, 27 Feb 2018 03:02:47 +0000
Message-ID: <35695.c368731069@nixpkgs.nixlore.dev>
In-Reply-To: <35695@nixpkgs.nixlore.dev>
References: <35695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35695#issuecomment-368731069
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing `ar` symlink while visiting this.  Build is fixed with first commit, but can't install with `nix-env` due to second problem.  See https://github.com/NixOS/nixpkgs/pull/34893#issuecomment-366655537 .
