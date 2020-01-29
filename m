From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Wed, 29 Jan 2020 23:07:56 +0000
Message-ID: <78775.rc372681117@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc372673649@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc372673649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r372681117
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/bash-variable-fix.patch b/pkgs/development/libraries/physics/geant4/bash-variable-fix.patch
> @@ -0,0 +1,29 @@
> +--- geant4.10.06/cmake/Modules/G4ConfigureGNUMakeHelpers.cmake	2019-12-06 02:10:17.000000000 -0500
> ++++ geant4.10.06.patched/cmake/Modules/G4ConfigureGNUMakeHelpers.cmake	2020-01-23 13:46:38.407873255 -0500

I've already submitted it upstream.  https://bugzilla-geant4.kek.jp/show_bug.cgi?id=2221
