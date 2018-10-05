From: "shreyanshk" <shreyanshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Fri, 05 Oct 2018 02:42:42 +0000
Message-ID: <47600.rc222879667@nixpkgs.nixlore.dev>
In-Reply-To: <47600.rc221695888@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev> <47600.rc221695888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r222879667
X-GitHub-Login: shreyanshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/010-call-rst2html-directly.patch b/pkgs/applications/misc/hugo/010-call-rst2html-directly.patch
> @@ -0,0 +1,51 @@
> [...]
> +--- a/helpers/content.go
> ++++ b/helpers/content.go
> +@@ -664,21 +664,9 @@ func getRstExecPath() string {
> + 	return path
> + }
> +
> +-func getPythonExecPath() string {
> +-	path, err := exec.LookPath("python")

Oh! let's wait for upstream to merge it.
