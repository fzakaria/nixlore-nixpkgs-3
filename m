From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluedevil: make bluez-qt a propagatedBuildInputs
Date: Fri, 26 Jul 2019 23:52:01 +0000
Message-ID: <65440.rc307941397@nixpkgs.nixlore.dev>
In-Reply-To: <65440.patch.ca5a42b59e3c@nixpkgs.nixlore.dev>
References: <65440@nixpkgs.nixlore.dev> <65440.patch.ca5a42b59e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65440#discussion_r307941397
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/bluedevil.nix b/pkgs/desktops/plasma-5/bluedevil.nix
> @@ -11,4 +11,5 @@ mkDerivation {
>      bluez-qt ki18n kio kwindowsystem plasma-framework qtdeclarative kcoreaddons

You can go ahead and remove this from `buildInputs`.
