From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 15 Jul 2017 01:36:45 +0000
Message-ID: <27319.c315500784@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315500784
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I'm excited about is being able to use `extend` with `mkDerivation`. `overideDerivation` doesn't compose, and `overrideAttrs` doesn't give you the fixedpoint, so having `override`+`extend`+`overridePackage` is a huge step up.
