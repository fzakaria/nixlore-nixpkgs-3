From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dfhack is mysteriously the wrong version
Date: Sun, 11 Mar 2018 18:19:56 +0000
Message-ID: <36819.c372136606@nixpkgs.nixlore.dev>
In-Reply-To: <36819@nixpkgs.nixlore.dev>
References: <36819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36819#issuecomment-372136606
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the commit that updated the package to r2 didn't change the checksum of the source - 00ad7c0c7bc9b9548b48efb1077ea3ff95ad4b47? (so Nix doesn'tt bother downloading a fresh copy and  uses the older source). /cc @abbradar
