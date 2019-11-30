From: "coderobe" <coderobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: init at 1.0.0
Date: Sat, 30 Nov 2019 23:16:58 +0000
Message-ID: <73918.rc352309518@nixpkgs.nixlore.dev>
In-Reply-To: <73918.patch.0de99691d42f@nixpkgs.nixlore.dev>
References: <73918@nixpkgs.nixlore.dev> <73918.patch.0de99691d42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73918#discussion_r352309518
X-GitHub-Login: coderobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nebula/default.nix b/pkgs/tools/networking/nebula/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slackhq";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0j7fna352z8kzx6n0hck7rp122c0v44j9syz0v30vq47xq2pwj5c";
> +  };
> +
> +  modSha256 = "130h0gc5z0w5inpc99y6mismwg3nyzk3bqdq5v9yclkxlhkbcp6d";

This `modSha256` does not match up with what i'm getting
