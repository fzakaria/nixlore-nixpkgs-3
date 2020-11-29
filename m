From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Sun, 29 Nov 2020 02:38:38 +0000
Message-ID: <86683.rc532133238@nixpkgs.nixlore.dev>
In-Reply-To: <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev> <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#discussion_r532133238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -1,44 +1,116 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Nicotine-Plus";
>      repo = "nicotine-plus";
> -    rev = "4e057d64184885c63488d4213ade3233bd33e67b";
> -    sha256 = "11j2qm67sszfqq730czsr2zmpgkghsb50556ax1vlpm7rw3gm33c";
> +    rev = "0f9e4e1c2391196d4070df5851ff48601aceaf7f";
> +    hash = "sha256-kSDqoxmX9beqL98tMQylbhCZVMmQy6/oVOyW1xnxFLY=";

```suggestion
    sha256 = "sha256-kSDqoxmX9beqL98tMQylbhCZVMmQy6/oVOyW1xnxFLY=";
```
