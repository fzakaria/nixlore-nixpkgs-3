From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: init at 0.11.0
Date: Tue, 13 Aug 2019 09:32:58 +0000
Message-ID: <66525.rc313302712@nixpkgs.nixlore.dev>
In-Reply-To: <66525.patch.1a72fe89f825@nixpkgs.nixlore.dev>
References: <66525@nixpkgs.nixlore.dev> <66525.patch.1a72fe89f825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66525#discussion_r313302712
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    license = with licenses; [ asl20 ];
> +    homepage = https://github.com/googleapis/google-cloud-cpp;
> +    description = ''
> +      C++ Idiomatic Clients for Google Cloud Platform services.
> +    '';

Descriptions should be one line without a period at the end.
