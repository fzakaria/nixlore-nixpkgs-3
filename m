From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 12:35:42 +0000
Message-ID: <28476.rc134738455@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134569434@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134569434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134738455
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/airsonic/default.nix b/pkgs/servers/misc/airsonic/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Personal media streamer";
> +    homepage = https://airsonic.github.io;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ disassembler ];
> +  };
> +}

rebased into two separate commits. Let me know if I need to change the message for the second to something else to meet standards.
