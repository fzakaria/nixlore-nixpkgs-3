From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Sun, 27 Oct 2019 18:11:09 +0000
Message-ID: <71976.rc339356068@nixpkgs.nixlore.dev>
In-Reply-To: <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev> <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#discussion_r339356068
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-rs/default.nix b/pkgs/tools/misc/powerline-rs/default.nix
> @@ -1,28 +1,24 @@
> [...]
> -    # Support for $COMPLETION_OUT:
> -    rev = "44679385a95dd9f3ebd9b093f9ef8925610e9a23";
> +    repo = pname;
> +    rev = version;
>  
> -    sha256 = "1mxkw6ydnqjyplbki2j9pbnlhxmkw9qqw54443a3cjmn2g08jyzp";
> +    sha256 = "0rqlxxl58dpfvm2idhi0vzinraf4bgiapmawiih9wxs599fnhm3y";
>    };

```suggestion

  buildInputs =  stdenv.lib.optional stdenv.isDarwin Security;
```
