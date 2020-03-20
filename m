From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pynanoleaf: init at 0.0.5
Date: Fri, 20 Mar 2020 04:42:00 +0000
Message-ID: <82962.rc395436956@nixpkgs.nixlore.dev>
In-Reply-To: <82962.patch.a08133fd8e96@nixpkgs.nixlore.dev>
References: <82962@nixpkgs.nixlore.dev> <82962.patch.a08133fd8e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82962#discussion_r395436956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynanoleaf/default.nix b/pkgs/development/python-modules/pynanoleaf/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/Oro/pynanoleaf;

rfc 45
```suggestion
    homepage = "https://github.com/Oro/pynanoleaf";
```
