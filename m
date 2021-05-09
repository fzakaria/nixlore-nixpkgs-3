From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Sun, 09 May 2021 22:48:53 +0000
Message-ID: <86316.rc628953895@nixpkgs.nixlore.dev>
In-Reply-To: <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r628953895
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -19,6 +19,8 @@
>  , fishPlugins
>  , procps
>  
> +, usePython ? true # used for autocompletion generation from manpages and browser config editing

```suggestion
# used for generating of autocompletion from manpages and editing config in the browser
, usePython ? true 
```
