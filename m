From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: init at 2.1.1
Date: Mon, 03 Feb 2020 06:21:43 +0000
Message-ID: <78859.rc373936995@nixpkgs.nixlore.dev>
In-Reply-To: <78859.rc372986448@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev> <78859.rc372986448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859#discussion_r373936995
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --replace v2.0.8 v${version}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Task and project manager designed to elementary OS";
> +    homepage = "https://planner-todo.web.app";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ dtzWill ];

o7
