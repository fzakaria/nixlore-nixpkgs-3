From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Thu, 08 Aug 2019 19:33:26 +0000
Message-ID: <66338.rc312207731@nixpkgs.nixlore.dev>
In-Reply-To: <66338.rc312205624@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.rc312205624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r312207731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -17,7 +27,7 @@ with lib;
>      # Automatically login as root.
>      displayManager.slim = {

Yep, I raised this in https://github.com/NixOS/nixpkgs/pull/66313#issue-305402121 at the very end. Some people had strong opinions though in the past.
