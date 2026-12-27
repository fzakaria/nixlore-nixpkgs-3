From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: refactor replace-workspace-values to reduce code duplication
Date: Sun, 27 Dec 2026 21:48:00 +0000
Message-ID: <596092.rc5068643222@nixpkgs.nixlore.dev>
In-Reply-To: <596092.rc5068341349@nixpkgs.nixlore.dev>
References: <596092@nixpkgs.nixlore.dev> <596092.rc5068341349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596092#discussion_r5068643222
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.nix b/pkgs/build-support/rust/replace-workspace-values.nix
> @@ -0,0 +1,14 @@
> +{
> +  writers,
> +  python3Packages,
> +}:
> +writers.writePython3Bin "replace-workspace-values" {

Ah! I see now. Easy to miss.
