From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 13:20:24 +0000
Message-ID: <31150.rc154071992@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154071992
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,154 @@ checksum can be then take from the failed build.
> [...]
> +    };
> +  };
> +in
> +
> +hello_0_1_0.override { crateOverrides = overrides; }
> +```
> +
> +Here, `crateOverrides` is expected to be a attribute set, where the

Nit: "an attribute set"
