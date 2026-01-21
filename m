From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Wed, 21 Jan 2026 02:39:03 +0000
Message-ID: <479537.c3775863296@nixpkgs.nixlore.dev>
In-Reply-To: <479537@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#issuecomment-3775863296
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260121023903.omDWcVnfweECpTfvtrCBV_AjrYChB7w9gH3l65XsVy0@z>

I'd suggest just use buildGraalvmNativeImage with the release uberjar, same approach as clojure-lsp from the same author @ericdallo

https://github.com/NixOS/nixpkgs/blob/c1cf4a5070f0bb176e2f563ffcf8c211180496bc/pkgs/by-name/cl/clojure-lsp/package.nix
