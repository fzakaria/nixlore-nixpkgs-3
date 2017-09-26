From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromBitbucket: url split in two when there is a space in rev
Date: Tue, 26 Sep 2017 07:46:47 +0000
Message-ID: <29733.c332114917@nixpkgs.nixlore.dev>
In-Reply-To: <29733@nixpkgs.nixlore.dev>
References: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733#issuecomment-332114917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `$urls` should be quoted at https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L85
