From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.1 -> 0.9.4
Date: Fri, 19 Oct 2018 11:45:06 +0000
Message-ID: <48691.rc226618442@nixpkgs.nixlore.dev>
In-Reply-To: <48691.patch.9570feeeb4ce@nixpkgs.nixlore.dev>
References: <48691@nixpkgs.nixlore.dev> <48691.patch.9570feeeb4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48691#discussion_r226618442
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dragonfly-reverb/default.nix b/pkgs/applications/audio/dragonfly-reverb/default.nix
> @@ -5,8 +5,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchgit {

Would you mind changing it to `fetchFromGitHub`?
