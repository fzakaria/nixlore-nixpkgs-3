From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 01:18:48 +0000
Message-ID: <73372.rc346085783@nixpkgs.nixlore.dev>
In-Reply-To: <73372@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372#discussion_r346085783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1411,6 +1411,12 @@
>      githubId = 411324;
>      name = "Carles Pagès";
>    };
> +  cptMikky = {

should be a separate commit before the package addition:

```
maintainers: add cptMikky
```
