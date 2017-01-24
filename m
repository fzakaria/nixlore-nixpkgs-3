From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Tue, 24 Jan 2017 05:02:14 +0000
Message-ID: <22054.rc97474925@nixpkgs.nixlore.dev>
In-Reply-To: <22054.rc97377637@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.rc97377637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r97474925
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "1606j5cfngryk4q21yiga1zvc3zpx4q8vqn6ljrvr679hpvlwni4";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "TREZOR Bridge daemon for TREZOR bitcoin hardware wallet";
> +    homepage = https://mytrezor.com;
> +    license = licenses.gpl3;
> +    maintainers = [];

I'll add both of us.
