From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 17:32:12 +0000
Message-ID: <607338.c8158644202@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8158644202
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On which nixpkgs git commit was this failure observed? `NIXPKGS_ALLOW_UNFREE=1 nix-build -A open-webui` succeeds on x86-linux on both nixos-26.11 (6aa7b2cef3e53e8098d6f01a7dc8f54b350f4957) and release-26.11 (9f28b8e3d0f3446cddae9a0fd8e221b1cc0dc098) git branches now.
