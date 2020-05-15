From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] the-way: init at 0.3.2
Date: Fri, 15 May 2020 16:40:22 +0000
Message-ID: <87710.rc425921290@nixpkgs.nixlore.dev>
In-Reply-To: <87710.rc425567343@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev> <87710.rc425567343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710#discussion_r425921290
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "out-of-cheese-error";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0vnqrlpmrc9mz1snd94w7rcxd5s7jfc84pl8j2hd01cvzfqjqjf3";
> +  };
> +
> +  cargoSha256 = "0l5yanrlx0km82w7rpa9kq6sq9dnb40im0hddabdrgjc2934m19v";
> +  doCheck = false;

Added it as the comment inside the derivation.
