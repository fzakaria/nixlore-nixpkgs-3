From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 19:49:22 +0000
Message-ID: <28029.c370905465@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-370905465
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I need to do something similar in `pkgs/build-support/bintools-wrapper/add-hardening.sh`, right? And it looks like the types of hardening aren't the same between the cc-wrapper and bintools-wrapper, so maybe it would make sense to do as you suggested and have e.g. `NIX_CC_WRAPPER_HARDENING_ENABLE` and `NIX_BINTOOLS_WRAPPER_HARDENING_ENABLE`, instead of just `NIX_HARDENING_ENABLE`.
