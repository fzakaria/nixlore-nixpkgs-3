From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre expression got broken recently
Date: Mon, 05 Aug 2019 13:19:38 +0000
Message-ID: <65313.c518230969@nixpkgs.nixlore.dev>
In-Reply-To: <65313@nixpkgs.nixlore.dev>
References: <65313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65313#issuecomment-518230969
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~With `--prefix` fixed, it builds, but fails to find msgpack at runtime:~~

@averelld 's suggestion seems to have fixed it, going to run the server for a bit and see if it explodes.
