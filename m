From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svaba: init at 1.1.0
Date: Thu, 31 Oct 2019 04:18:02 +0000
Message-ID: <72326.rc340954568@nixpkgs.nixlore.dev>
In-Reply-To: <72326.patch.9d7010092e54@nixpkgs.nixlore.dev>
References: <72326@nixpkgs.nixlore.dev> <72326.patch.9d7010092e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72326#discussion_r340954568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/svaba/default.nix b/pkgs/applications/science/biology/svaba/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook postInstal
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Structural variant and INDEL caller for DNA sequencing data, using genome-wide local assembly";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ scalavision ];
> +    platforms = platforms.linux;

add the github repo as a home page, please
