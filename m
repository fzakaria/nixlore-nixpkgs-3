From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'mess' build failure
Date: Sun, 05 May 2019 10:55:58 +0000
Message-ID: <60897.c489414915@nixpkgs.nixlore.dev>
In-Reply-To: <60897@nixpkgs.nixlore.dev>
References: <60897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60897#issuecomment-489414915
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package source is at https://github.com/NixOS/nixpkgs/blob/435c76208b7322696fdebdfa8cededb60d67261c/pkgs/misc/emulators/mess/default.nix

It looks the URL might have changed, it would be helpful if you could find if there is a new one, or otherwise elaborate on what could be wrong with the package. You could try `overrideAttrs` the `src` attribute of the `mkDerivation` - which is to say the package - using an out of tree .nix file for testing.
