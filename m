From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-powerlevel10k init at 2019-07-28
Date: Sat, 04 Jan 2020 16:16:27 +0000
Message-ID: <65246.rc363042887@nixpkgs.nixlore.dev>
In-Reply-To: <65246.patch.3d31a41034b9@nixpkgs.nixlore.dev>
References: <65246@nixpkgs.nixlore.dev> <65246.patch.3d31a41034b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65246#discussion_r363042887
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`
> +
> +let
> +  version = "2019-07-28";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "powerlevel10k-${version}";

```suggestion
  pname = "powerlevel10k";
  version = "2019-07-28";
```
