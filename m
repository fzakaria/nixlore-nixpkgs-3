From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: init at 2.1.1
Date: Thu, 30 Jan 2020 14:39:23 +0000
Message-ID: <78859.rc372986233@nixpkgs.nixlore.dev>
In-Reply-To: <78859.patch.6c2fec5941f0@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev> <78859.patch.6c2fec5941f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859#discussion_r372986233
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, webkitgtk
> +, appstream
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "elementary-planner";
> +  version = "2.1.1";
> +  src = fetchFromGitHub {

```suggestion
  
  src = fetchFromGitHub {
```
