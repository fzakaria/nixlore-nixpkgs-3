From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.1, unify with `leanPackages.lean4`
Date: Fri, 18 Dec 2026 14:29:23 +0000
Message-ID: <587419.c7843368899@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-7843368899
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate if someone can send follow ups around:

1. `leangz/package.nix` contains now dead code for `versionCheckHook`.
2. `macos-test-flags-gnu.patch` should still link to the upstream discussion.
3. `lean4.section.md` in the manual needs update, there's now Lean libraries
4. `cadical'` probably needs to appear only in either nativeBuildInputs or buildInputs I believe.
