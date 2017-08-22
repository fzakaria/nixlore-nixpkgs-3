From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Tue, 22 Aug 2017 18:47:47 +0000
Message-ID: <28476.rc134569434@nixpkgs.nixlore.dev>
In-Reply-To: <28476.patch.7b982fcb091a@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.patch.7b982fcb091a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134569434
X-GitHub-Login: bjornfor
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

Please factor out adding of airsonic package in a separate commit. (That's _commit_ not _PR_.)
