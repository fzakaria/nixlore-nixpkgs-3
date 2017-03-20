From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The new NIX_SSL_CERT_FILE changes break terraform (and probably other go projects) on Darwin
Date: Mon, 20 Mar 2017 14:43:45 +0000
Message-ID: <24124.c287780501@nixpkgs.nixlore.dev>
In-Reply-To: <24124@nixpkgs.nixlore.dev>
References: <24124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24124#issuecomment-287780501
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can start with the patch for terraform and see if there's something that can be extracted to `buildGoPackage` or can be done as part of go2nix if we found that it can't be done in pure nix.
