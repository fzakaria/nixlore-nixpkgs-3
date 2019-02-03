From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 19:13:47 +0000
Message-ID: <54996.rc253315072@nixpkgs.nixlore.dev>
In-Reply-To: <54996.rc253310509@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.rc253310509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253315072
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
> @@ -0,0 +1,146 @@
> [...]
> +        default = null;
> +        description = "Path to a .htpasswd file. This flag is optional. Please read https://httpd.apache.org/docs/2.4/programs/htpasswd.html";
> +      };
> +
> +      tlsCertFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        description = "Path to a pem encoded certificate file";

Oh sorry, confused it with a dot/full stop. All descriptions should have a `.` at the end.
