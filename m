From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.1.0 -> 6.1.1
Date: Sun, 18 Nov 2018 23:20:44 +0000
Message-ID: <50644.rc234467589@nixpkgs.nixlore.dev>
In-Reply-To: <50644.patch.7d2478cbfc20@nixpkgs.nixlore.dev>
References: <50644@nixpkgs.nixlore.dev> <50644.patch.7d2478cbfc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50644#discussion_r234467589
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -5,7 +5,7 @@ let platformString = if stdenv.isDarwin then "osx"
>                       else if stdenv.isLinux then "linux"
>                       else throw "unsupported platform";
>      platformSha = if stdenv.isDarwin then "0jngmqxjiiz5dpgky027wl0s3nn321rxs6kxab27kmp031j65x8g"

darwin hash needs an update too.
