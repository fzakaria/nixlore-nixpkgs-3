From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc, ghc: disable PIE hardening when enabled by default (musl for now :))
Date: Fri, 16 Nov 2018 03:55:03 +0000
Message-ID: <50426.c439274087@nixpkgs.nixlore.dev>
In-Reply-To: <50426@nixpkgs.nixlore.dev>
References: <50426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50426#issuecomment-439274087
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to build anything in the first place suggests aarch64 failure is unrelated/pre-existing.  This shouldn't trigger any new builds for non-musl.
