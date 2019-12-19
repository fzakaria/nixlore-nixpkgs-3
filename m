From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo-cowsay: init at 1.0.0
Date: Thu, 19 Dec 2019 08:24:06 +0000
Message-ID: <75883.rc359735052@nixpkgs.nixlore.dev>
In-Reply-To: <75883.patch.05fd02d2352f@nixpkgs.nixlore.dev>
References: <75883@nixpkgs.nixlore.dev> <75883.patch.05fd02d2352f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75883#discussion_r359735052
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neo-cowsay/default.nix b/pkgs/tools/misc/neo-cowsay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  modSha256 = "063ds35dzv8m4bjk7v1q3f6jwyp7j5jrkrhrl41z1c1mbzzkagkq";
> +
> +  subPackages = [ "cmd/cowsay" "cmd/cowthink" ];
> +
> +  meta = with lib; {
> +    description = "Cowsay reborn, written in Go";
> +    homepage = "https://github.com/Code-Hex/Neo-cowsay";
> +    license = with licenses; [artistic1 /* or */ gpl3];

```suggestion
    license = with licenses; [ artistic1 /* or */ gpl3 ];
```
