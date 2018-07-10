From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip2nix: package needs an older version of pip
Date: Tue, 10 Jul 2018 14:17:36 +0000
Message-ID: <43275.c403838873@nixpkgs.nixlore.dev>
In-Reply-To: <43275@nixpkgs.nixlore.dev>
References: <43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43275#issuecomment-403838873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wrote, pass on `installFlags = [ "--ignore-installed" ];.` to the `pip` expression.
