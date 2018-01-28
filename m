From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails to cross-compile for armv7 due to it using cross-compiled perl during the build
Date: Sun, 28 Jan 2018 00:28:20 +0000
Message-ID: <34273.c361027665@nixpkgs.nixlore.dev>
In-Reply-To: <34273@nixpkgs.nixlore.dev>
References: <34273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34273#issuecomment-361027665
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the `bzip2` workaround I don't think is still needed (or should be addressed differently), curl needs to also be a nativeBuildInput... even so there was a problem cross-compiling IIRC? Will report back shortly.
