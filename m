From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 19:00:30 +0000
Message-ID: <22668.c279167840@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279167840
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exactly, which is *before* the compiler runs. Therefore NIX_CFLAGS_COMPILE aren't shown.
