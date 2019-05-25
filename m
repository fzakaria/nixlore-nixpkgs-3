From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytcc: init at 1.8.1
Date: Sat, 25 May 2019 01:58:36 +0000
Message-ID: <61998.rc287547186@nixpkgs.nixlore.dev>
In-Reply-To: <61998.patch.8ca86c757db9@nixpkgs.nixlore.dev>
References: <61998@nixpkgs.nixlore.dev> <61998.patch.8ca86c757db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61998#discussion_r287547186
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ytcc/default.nix b/pkgs/tools/networking/ytcc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false;
> +  propagatedBuildInputs = with python3Packages; [ feedparser lxml sqlalchemy youtube-dl ];
> +
> +  nativeBuildInputs = [ gettext ];
> +
> +  meta = {
> +    description = "Command Line tool to keep track of your favourite YouTube channels without signing up for a Google account.";

No period at end please.
