From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 17:13:46 +0000
Message-ID: <46554.rc218519118@nixpkgs.nixlore.dev>
In-Reply-To: <46554.patch.33b4de42e987@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev> <46554.patch.33b4de42e987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#discussion_r218519118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive/default.nix b/pkgs/development/python-modules/pydrive/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ oauth2client pyyaml google_api_python_client ];
> +
> +  # does not work due missing secrets file
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/googledrive/PyDrive;
> +    description = "PyDrive is a wrapper library of google-api-python-client that simplifies many common Google Drive API tasks";

Don't repeat name of package
