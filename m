From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugin specification for postgres service
Date: Sat, 10 Dec 2016 13:47:42 +0000
Message-ID: <21042.c266209560@nixpkgs.nixlore.dev>
In-Reply-To: <21042@nixpkgs.nixlore.dev>
References: <21042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21042#issuecomment-266209560
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion it is fine for then to manually override them, or, even better, use overridePackages on the whole pkgs to select another default postgresql version.
