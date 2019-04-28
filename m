From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added support for python caldav package
Date: Sun, 28 Apr 2019 22:21:57 +0000
Message-ID: <60374.rc279214910@nixpkgs.nixlore.dev>
In-Reply-To: <60374.patch.d4a123273307@nixpkgs.nixlore.dev>
References: <60374@nixpkgs.nixlore.dev> <60374.patch.d4a123273307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60374#discussion_r279214910
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1ll9knpc50yxx858hrvfnapdi2a6g1pz9cnjhwffry2x7r4ckarz";
> +  };
> +
> +  meta = with lib; {
> +    description = "This project is a CalDAV (RFC4791) client library for Python.";
> +    homepage = "http://pythonhosted.org/caldav/";
> +    license = licenses.apache2;

The license attribute is `asl20`, not `apache2`
