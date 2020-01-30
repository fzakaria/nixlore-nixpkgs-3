From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 0.6.2
Date: Thu, 30 Jan 2020 19:44:42 +0000
Message-ID: <78815.rc373156274@nixpkgs.nixlore.dev>
In-Reply-To: <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
References: <78815@nixpkgs.nixlore.dev> <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78815#discussion_r373156274
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ qmake pkgconfig libssh ];
> +  buildInputs = [ qtbase wrapQtAppsHook];
> +
> +  meta = with stdenv.lib; {
> +    description = "Qt-based Graphical User Interface for systemd's journalctl command";
> +    homepage = https://github.com/pentix/qjournalctl;

Quote URL please.
