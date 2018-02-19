From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools.debBuild: split checkinstall into separate phase
Date: Mon, 19 Feb 2018 13:42:08 +0000
Message-ID: <21531.rc169078415@nixpkgs.nixlore.dev>
In-Reply-To: <21531.rc124685336@nixpkgs.nixlore.dev>
References: <21531@nixpkgs.nixlore.dev> <21531.rc124685336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21531#discussion_r169078415
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
> @@ -87,12 +90,12 @@ vmTools.runInLinuxImage (stdenv.mkDerivation (
>          echo "file deb-extra $(ls $i/debs/*.deb | sort | head -1)" >> $out/nix-support/hydra-build-products

Sorry, seems I've missed your message a long time ago. Do you perhaps remember what did you mean? I haven't changed this line so I'm unsure.
