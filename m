From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfetch: init at 0.4.0
Date: Sat, 14 Dec 2019 17:06:06 +0000
Message-ID: <75643.rc357928062@nixpkgs.nixlore.dev>
In-Reply-To: <75643.patch.9496d086b87e@nixpkgs.nixlore.dev>
References: <75643@nixpkgs.nixlore.dev> <75643.patch.9496d086b87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75643#discussion_r357928062
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pfetch/default.nix b/pkgs/tools/misc/pfetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pfetch $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A pretty system information tool written in POSIX sh.";

```suggestion
    description = "A pretty system information tool written in POSIX sh";
```
