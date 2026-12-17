From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Thu, 17 Dec 2026 23:32:37 +0000
Message-ID: <595697.rc4970740243@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4970320224@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4970320224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970740243
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217233237.KvipJmot9Unwq5xswFcNuXXxrAMS9UBxId3_HRd-f0A@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix

nixpkgs' cvc5 builds fine, but Verus refuses any version other than 1.3.4, which predates cvc5's fix for CMake 4.5. We're backporting the fix here so that we can build 1.3.4 with nixpkgs' CMake.
