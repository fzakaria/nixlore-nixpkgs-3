From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: init at 0.13.3
Date: Thu, 12 Dec 2019 17:16:08 +0000
Message-ID: <75548.rc357268337@nixpkgs.nixlore.dev>
In-Reply-To: <75548.patch.84163bf4c80c@nixpkgs.nixlore.dev>
References: <75548@nixpkgs.nixlore.dev> <75548.patch.84163bf4c80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75548#discussion_r357268337
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2025,6 +2025,8 @@ in
>  
>    step-cli = callPackage ../tools/security/step-cli { };
>  
> +  step-ca = callPackage ../tools/security/step-ca { };

(nitpick, feel free to ignore)
step-ca comes before step-cli alphabetically
