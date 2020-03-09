From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Mon, 09 Mar 2020 00:46:04 +0000
Message-ID: <75312.rc389424671@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r389424671
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mmh";
> +  version = "0.4";
> +  buildInputs = [ ncurses ];
> +  patches = [
> +    ./patches/adjust-bash-completion-script.patch
> +    ./patches/fix-spelling-errors.patch
> +    ./patches/multipart-ascii.patch

Is there a stable url from which these could be fetched?
Also, please clarify what the "adjust-bash-completion-script.patch" is doing.
