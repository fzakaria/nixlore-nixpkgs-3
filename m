From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-*: remove top-level expressions
Date: Thu, 22 Jan 2026 07:21:00 +0000
Message-ID: <474939.c3782915673@nixpkgs.nixlore.dev>
In-Reply-To: <474939@nixpkgs.nixlore.dev>
References: <474939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474939#issuecomment-3782915673
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260122072100.r0ZvwBGbRsrqromOyJ_DVtjrCCpb5XE-nZPrhGGImoI@z>

@qweered I had the same idea when doing the original packaging, but nixpkgs-vet does not like it:

    - pkgs/by-name/gi/git-credential-aol: File package.nix at line 6 contains the path expression "../git-credential-email/package.nix" which may point outside the directory of that package.
