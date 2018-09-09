From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 04:37:56 +0000
Message-ID: <46365.rc216147010@nixpkgs.nixlore.dev>
In-Reply-To: <46365.rc216132322@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.rc216132322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216147010
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vocal/default.nix b/pkgs/applications/audio/vocal/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "needle-and-thread";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "09cm4azyaa9fmfymygf25gf0klpm5p04k6bc1i90jhw0f1im8sgl";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

I think you told me this before and the setup hook takes care of this so all I have to do is add `ninja` and it's good.
Yet it cries `ninja: error: loading 'build.ninja': No such file or directory`
