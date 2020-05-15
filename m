From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] the-way: init at 0.3.2
Date: Fri, 15 May 2020 05:02:43 +0000
Message-ID: <87710.rc425567419@nixpkgs.nixlore.dev>
In-Reply-To: <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev> <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710#discussion_r425567419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0vnqrlpmrc9mz1snd94w7rcxd5s7jfc84pl8j2hd01cvzfqjqjf3";
> +  };
> +
> +  cargoSha256 = "0l5yanrlx0km82w7rpa9kq6sq9dnb40im0hddabdrgjc2934m19v";
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A terminal code snippets manager";

Personal preference to remove articles
```suggestion
    description = "Terminal code snippets manager";
```
