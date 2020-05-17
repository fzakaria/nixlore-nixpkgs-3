From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Sun, 17 May 2020 23:28:29 +0000
Message-ID: <85899.rc426317048@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc416759497@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc416759497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r426317048
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.6.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16h4wn7f54rw30jrya7rmqkx3f51pxn8cplid95v880md8yqdhb8";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx setuptools-lint xlib ];

You're right, I put it in `nativeBuildInputs` now
