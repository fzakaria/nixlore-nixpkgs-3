From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: update point releases and unify build
Date: Thu, 10 May 2018 07:19:01 +0000
Message-ID: <40277.rc187257916@nixpkgs.nixlore.dev>
In-Reply-To: <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
References: <40277@nixpkgs.nixlore.dev> <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40277#discussion_r187257916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  ansible_2_5 = generic {
> +    version = "2.5.2";
> +    sha256  = "1r9sq30xz3jrvx6yqssj5wmkml1f75rx1amd7g89f3ryngrq6m59";
> +  };
> +
> +  ansible2 = ansible_2_5;

Should be 2.4. 2.5 is still in development.
