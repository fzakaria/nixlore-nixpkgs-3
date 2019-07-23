From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 10:41:35 +0000
Message-ID: <61438.rc306249693@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304323783@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304323783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306249693
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "4051c70c9318c837981384cbb23f3e9eb1bd0892";
> +    sha256 = "0sd8n3j3rishks3gyqj2jyqhps7hmlfjyz8i0w8v98cczhhh04rq";
> +    fetchSubmodules = false;
> +  };
> +
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ gettext python elfutils ];

Ah sorry didn't catch that. Please ignore my comment, you're spot on.
