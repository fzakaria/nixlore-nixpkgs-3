From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] os-prober: init at 1.65
Date: Sat, 24 Dec 2016 22:35:41 +0000
Message-ID: <21385.rc93822039@nixpkgs.nixlore.dev>
In-Reply-To: <21385.patch.7c5aa58d678c@nixpkgs.nixlore.dev>
References: <21385@nixpkgs.nixlore.dev> <21385.patch.7c5aa58d678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21385#discussion_r93822039
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        --run "[ -d /var/lib/os-prober ] || mkdir /var/lib/os-prober"
> +    done;
> +  '';
> +
> +  meta = {
> +    description = "Utility to detect other OSs on a set of drives";
> +    homepage = http://packages.debian.org/source/sid/os-prober;
> +    license = stdenv.lib.licenses.gpl2Plus;

Do you want to maintain this package?
