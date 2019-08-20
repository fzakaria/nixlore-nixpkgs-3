From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sampler: init at 1.0.3
Date: Tue, 20 Aug 2019 20:52:59 +0000
Message-ID: <67036.rc315897888@nixpkgs.nixlore.dev>
In-Reply-To: <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
References: <67036@nixpkgs.nixlore.dev> <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67036#discussion_r315897888
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sampler/default.nix b/pkgs/applications/misc/sampler/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = [ alsaLib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Tool for shell commands execution, visualization and alerting";
> +    homepage = "https://sampler.dev";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ uvnikita ];

Do go modules usually have a platforms meta field?
