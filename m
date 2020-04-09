From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-multihash: init at 0.2.3
Date: Thu, 09 Apr 2020 18:13:36 +0000
Message-ID: <83203.rc406387487@nixpkgs.nixlore.dev>
In-Reply-To: <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
References: <83203@nixpkgs.nixlore.dev> <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83203#discussion_r406387487
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multihash/default.nix b/pkgs/development/python-modules/py-multihash/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    base58
> +    morphys
> +    six
> +    variants
> +    varint
> +  ];
> +
> +  checkInputs = [

```suggestion
  checkInputs = [
    pytest
```

```
  Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
  No local packages or working download links found for pytest
  error: Could not find suitable distribution for Requirement.parse('pytest')
```
