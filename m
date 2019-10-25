From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: mkDerivation
Date: Fri, 25 Oct 2019 07:48:08 +0000
Message-ID: <70679.c546243601@nixpkgs.nixlore.dev>
In-Reply-To: <70679@nixpkgs.nixlore.dev>
References: <70679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70679#issuecomment-546243601
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra due to some relatively recent changes in `qt` passing `mkDerivation` for packages which use `libsForQt5.callPackage` instead of `callPackage` is required. See https://github.com/NixOS/nixpkgs/issues/65399 for details.
