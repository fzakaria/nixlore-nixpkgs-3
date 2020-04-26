From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk8 compile statically
Date: Sun, 26 Apr 2020 17:55:54 +0000
Message-ID: <85902.c619594941@nixpkgs.nixlore.dev>
In-Reply-To: <85902@nixpkgs.nixlore.dev>
References: <85902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85902#issuecomment-619594941
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I tested both with `pkgsStatic` and `pkgsMusl` but it doesn't matter in terms of this bug, and I think it doesn't make sense to call these packages as they increase the package size substantially, calling the dependencies individually, makes it possible to use the current stdenv throughout.
