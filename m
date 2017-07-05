From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostGIS/GDAL contain unfree dependencies
Date: Wed, 05 Jul 2017 14:02:20 +0000
Message-ID: <27146.c313112101@nixpkgs.nixlore.dev>
In-Reply-To: <27146@nixpkgs.nixlore.dev>
References: <27146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27146#issuecomment-313112101
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phile314 The license says that you can do *decoding* of szip, just no *encoding* if you distribute. *However*, in the case of Nix, distributing *instructions* to build the whole thing from *source* is *OK*. So, it's just a matter of changing the defaults and allowing for a code path to build from source. 

Disabling might be a safe solution from a legal point of view, but it's not what the users want to hear.
