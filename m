From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 06 Feb 2020 09:06:40 +0000
Message-ID: <68897.rc375712297@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r375712297
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -0,0 +1,48 @@
> +{

Given the concept is still "new" I think its worth adding here a comment or reference to what a Flake is (e.g. link to the RFC), especially as this is a top-level file.
