From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: init at 0.8.0
Date: Tue, 24 Mar 2020 11:23:23 +0000
Message-ID: <83183.rc397079201@nixpkgs.nixlore.dev>
In-Reply-To: <83183.patch.6d6f5d169279@nixpkgs.nixlore.dev>
References: <83183@nixpkgs.nixlore.dev> <83183.patch.6d6f5d169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83183#discussion_r397079201
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1hybw4nqgv2l8l4vfcsk8db540a66sh7sb32byhgpcky154zasal";
> +  };
> +
> +  cargoSha256 = "1wfk7v70c7xqfcnlp9fmv7cs8d6ydh90502s5p15zy2qrsvan73p";
> +
> +  meta = with stdenv.lib; {
> +    description = "Sort of like top or htop but with zoom-able charts, network, and disk usage";
> +    homepage = https://github.com/bvaisvil/zenith;

RFC 0045 deprecated unquoted URLs

```suggestion
    homepage = "https://github.com/bvaisvil/zenith";
```
