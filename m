From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python packages.holidays 0.10.1
Date: Wed, 11 Mar 2020 08:01:33 +0000
Message-ID: <82162.rc390797183@nixpkgs.nixlore.dev>
In-Reply-To: <82162.rc390479173@nixpkgs.nixlore.dev>
References: <82162@nixpkgs.nixlore.dev> <82162.rc390479173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82162#discussion_r390797183
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/convertdate/default.nix b/pkgs/development/python-modules/convertdate/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "04j8k7a9qndmawy3m345py74y18hw7lb6gc0qp0mr8d68x99xjq0";
> +  };
> +
> +  propagatedBuildInputs = [ pymeeus pytz ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/fitnr/convertdate;

Got an answer from IRC. Thanks, fixed.
