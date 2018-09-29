From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43.0 -> 0.44.0
Date: Sat, 29 Sep 2018 20:34:30 +0000
Message-ID: <46153.rc221439190@nixpkgs.nixlore.dev>
In-Reply-To: <46153.patch.dc9a354cbb57@nixpkgs.nixlore.dev>
References: <46153@nixpkgs.nixlore.dev> <46153.patch.dc9a354cbb57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46153#discussion_r221439190
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -11,14 +11,14 @@ let
> [...]
>    name = "openmw-${version}";
>  
>    src = fetchFromGitHub {
>      owner = "OpenMW";
>      repo = "openmw";
> -    rev = name;
> -    sha256 = "1nybxwp77qswjayf0g9xayp4x1xxq799681rhjlggch127r07ifi";
> +    rev = "ef85b1393aeaec905f6310abca29b4e0f42db901";

This should use the openmw-0.44.0 tag which corresponds to that hash for clarity.
