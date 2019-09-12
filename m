From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Thu, 12 Sep 2019 15:06:08 +0000
Message-ID: <64998.rc323794071@nixpkgs.nixlore.dev>
In-Reply-To: <64998.rc323555478@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev> <64998.rc323555478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#discussion_r323794071
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeyhex/default.nix b/pkgs/development/python-modules/monkeyhex/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  meta = with lib; {
> +    description = "A small library to assist users of the python shell who work in contexts where printed numbers are more usefully viewed in hexadecimal";
> +    homepage = "https://github.com/rhelmot/monkeyhex";
> +    license = licenses.bsd2;

Good catch!
Thanks :)
