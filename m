From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Sat, 22 Aug 2026 18:52:58 +0000
Message-ID: <545530.rc3836763633@nixpkgs.nixlore.dev>
In-Reply-To: <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3836763633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822185258.5Fbm1kVGRepacZFAyYjy3pAozrSTCwA6nWrMoPK-cFw@z>

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    tag = "oneclient-${finalAttrs.version}";
> +    hash = "sha256-v3hIuTsfKKxbEORezETWZ23JxhfRWXv2kEJjRH0zh1k=";
> +  };
> +
> +  cargoHash = "sha256-FYT7V8OL+/7d3cuy9ZdyN3uqSo25yYbZxrmaooY2ezg=";
> +
> +  env = {
> +    # See pkgs/by-name/ne/neovide/package.nix

```suggestion
```
