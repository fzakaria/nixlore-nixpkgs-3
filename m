From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbec: init at 0.7.5
Date: Tue, 17 Sep 2019 17:20:32 +0000
Message-ID: <68717.rc325289731@nixpkgs.nixlore.dev>
In-Reply-To: <68717.patch.a0f7cd09977a@nixpkgs.nixlore.dev>
References: <68717@nixpkgs.nixlore.dev> <68717.patch.a0f7cd09977a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68717#discussion_r325289731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/qbec/default.nix b/pkgs/applications/networking/cluster/qbec/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "qbec";
> +    rev = "v${version}";
> +    sha256 = "1q3rbxih4fn0zv8dni5dxb3pq840spplfy08x941najqfgflv9gb";
> +  };
> +
> +  modSha256 = "0s1brqvzm1ghhqb46aqfj0lpnaq76rav0hwwb82ccw8h7052y4jn";
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
