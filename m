From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dontUse$framework$phase to buildRustPackage and friends
Date: Tue, 02 Jun 2020 15:27:16 +0000
Message-ID: <66148.c637618452@nixpkgs.nixlore.dev>
In-Reply-To: <66148@nixpkgs.nixlore.dev>
References: <66148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66148#issuecomment-637618452
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things like `dontBuild` `dontUnpack` should work with buildRustPackage. Not sure what is missing.
