From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yattag: init at 1.10.1
Date: Mon, 26 Nov 2018 01:05:45 +0000
Message-ID: <51056.rc236100601@nixpkgs.nixlore.dev>
In-Reply-To: <51056.patch.f8e2484f748b@nixpkgs.nixlore.dev>
References: <51056@nixpkgs.nixlore.dev> <51056.patch.f8e2484f748b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51056#discussion_r236100601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yattag/default.nix b/pkgs/development/python-modules/yattag/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0r3pwfygvpkgc0hzxc6z8dl56g6brlh52r0x8kcjhywr1biahqb2";
> +  };
> +
> +  meta = with lib; {
> +    description = "Generate HTML or XML in a pythonic way. Pure python alternative to web template engines. Can fill HTML forms with default values and error messages.";
> +    homepage = http://www.yattag.org/;
> +  };

We actually want to have a `license` field in the meta section for documentation purposes and to prevent possible legal issues in certain setups.

Also, have you thought about adding yourself as maintainer to the package?
