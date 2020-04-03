From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disk-filltest: init at 0.8.1
Date: Fri, 03 Apr 2020 20:54:24 +0000
Message-ID: <82242.rc403329022@nixpkgs.nixlore.dev>
In-Reply-To: <82242.patch.a1582ae7555c@nixpkgs.nixlore.dev>
References: <82242@nixpkgs.nixlore.dev> <82242.patch.a1582ae7555c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82242#discussion_r403329022
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/disk-filltest/default.nix b/pkgs/tools/system/disk-filltest/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub
> +}:

Should be on one line
