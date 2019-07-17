From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk build fails. Access denied to obj/ in /nix/store/XXX/XXX/obj/
Date: Wed, 17 Jul 2019 20:24:39 +0000
Message-ID: <64466.c512554461@nixpkgs.nixlore.dev>
In-Reply-To: <64466@nixpkgs.nixlore.dev>
References: <64466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64466#issuecomment-512554461
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved. Was a simple mistake of trying to output to the original source file dir instead out $out
