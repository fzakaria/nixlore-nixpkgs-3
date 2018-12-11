From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftclient: init at 3.6.0
Date: Tue, 11 Dec 2018 18:46:04 +0000
Message-ID: <51815.rc240742398@nixpkgs.nixlore.dev>
In-Reply-To: <51815.rc240579168@nixpkgs.nixlore.dev>
References: <51815@nixpkgs.nixlore.dev> <51815.rc240579168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51815#discussion_r240742398
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/swiftclient/default.nix b/pkgs/tools/admin/swiftclient/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  propagatedBuildInputs = [ requests six pbr ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/openstack/python-swiftclient;
> +    description = "Python bindings to the OpenStack Object Storage API";
> +    license = licenses.apache;

Ah yes, thanks that's the one. Weird that my local build succeeded with this error in it.
