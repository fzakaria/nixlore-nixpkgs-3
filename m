From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wf-recorder: init at unstable-2019-03-12
Date: Fri, 15 Mar 2019 02:26:10 +0000
Message-ID: <57662.rc265831150@nixpkgs.nixlore.dev>
In-Reply-To: <57662.patch.bc9d5b7bef77@nixpkgs.nixlore.dev>
References: <57662@nixpkgs.nixlore.dev> <57662.patch.bc9d5b7bef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57662#discussion_r265831150
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/wf-recorder/default.nix b/pkgs/applications/video/wf-recorder/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "wf-recorder-${version}";
> +  version = "2019-03-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "ammen99";
> +    repo = "wf-recorder";

```suggestion
    repo = pname;
```
