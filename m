From: "neeasade" <neeasade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvc: init at unstable-2017-03-18
Date: Sun, 19 Mar 2017 16:31:34 +0000
Message-ID: <24037.rc106811415@nixpkgs.nixlore.dev>
In-Reply-To: <24037.rc106808004@nixpkgs.nixlore.dev>
References: <24037@nixpkgs.nixlore.dev> <24037.rc106808004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24037#discussion_r106811415
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ socat makeWrapper ];
> +  outputs = [ "out" ];
> +
> +  meta = {
> +    description = "A mpc-like control interface for mpv";
> +    homepage = https://github.com/wildefyr/mpvc;
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.linux;

sure yes -- should I edit this PR to add to maintainers list?
