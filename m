From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Tue, 22 Oct 2019 21:45:23 +0000
Message-ID: <70909.rc337765447@nixpkgs.nixlore.dev>
In-Reply-To: <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r337765447
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vc954pbw31f3hr3zfnn1a12rr6x6ib1pvahpwz2r6iwqjp7mvrp";
> +    format = "wheel";
> +  };
> +
> +  format = "wheel";

```suggestion
```
