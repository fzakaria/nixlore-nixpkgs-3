From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Thu, 01 Mar 2018 18:42:50 +0000
Message-ID: <31027.c369689346@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-369689346
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I haven't tried it with matplotlib; I'll do it later tomorrow if you haven't already.

`--add-fixed sha256` is mentioned somewhere but usually only `nix-prefetch-url` is advertised. I hope this all just does away with new `nix` CLI which has commands for adding a file to the store.

All files added in this way will be cleaned up on the next garbage collection. Of course cuDNN the package will remain if you have something referencing it.
