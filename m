From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 14:02:02 +0000
Message-ID: <23914.rc106171672@nixpkgs.nixlore.dev>
In-Reply-To: <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106171672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jose/default.nix b/pkgs/development/python-modules/python-jose/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "mpdavis";
> +    repo = "python-jose";
> +    rev = version;
> +    sha256 = "0933pbflv2pvws5m0ksz8y1fqr8m123smmrbr5k9a71nssd502sv";
> +  };
> +  patches = [
> +    # to use pycryptodme instead of pycrypto
> +    ./pycyprtodome.patch

filename
