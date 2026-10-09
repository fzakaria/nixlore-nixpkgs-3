From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fontc: 0.6.0 -> 2.0.1, switch to fetchFromGitHub, enable tests, modernize
Date: Fri, 09 Oct 2026 17:21:17 +0000
Message-ID: <561525.rc4232735905@nixpkgs.nixlore.dev>
In-Reply-To: <561525.rc4009860726@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev> <561525.rc4009860726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525#discussion_r4232735905
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009172117.phwNrwUVtVmUsz3YWYuCJptDybnRnE6SwUVRJN8zdyU@z>

> diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix

Assuming this is supposed to mean `MIT OR Apache-2.0`, `lib.licenses.OR` could be used to express this. If in doubt, I'd recommend asking upstream.
