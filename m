From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windows Cross Compilation
Date: Sun, 31 Dec 2017 05:50:29 +0000
Message-ID: <33182.c354586800@nixpkgs.nixlore.dev>
In-Reply-To: <33182@nixpkgs.nixlore.dev>
References: <33182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33182#issuecomment-354586800
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnikolic You may also use `callPackage` without files, e.g. `my-package = callPackage ({ stdenv }: stdenv.mkDerivation ...) { }`
