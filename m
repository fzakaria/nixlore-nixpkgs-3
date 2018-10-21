From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: init at 1.0.4
Date: Sun, 21 Oct 2018 22:09:22 +0000
Message-ID: <48614.rc226880401@nixpkgs.nixlore.dev>
In-Reply-To: <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
References: <48614@nixpkgs.nixlore.dev> <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48614#discussion_r226880401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8571,6 +8571,8 @@ with pkgs;
>  
>    kubectx = callPackage ../development/tools/kubectx { };
>  
> +  kube-prombt = callPackage ../development/tools/kube-prompt { };

```suggestion
  kube-prompt = callPackage ../development/tools/kube-prompt { };
```
