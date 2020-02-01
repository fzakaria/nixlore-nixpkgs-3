From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updating node packages and adding yaml-language-server
Date: Sat, 01 Feb 2020 00:14:28 +0000
Message-ID: <78926.c580964595@nixpkgs.nixlore.dev>
In-Reply-To: <78926@nixpkgs.nixlore.dev>
References: <78926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78926#issuecomment-580964595
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review result:

```
error: build of '/nix/store/s27xjzgf8vq8h7jisvqdny2z6bwyc9dv-env.drv' failed
1 package failed to build:
lumo

28 package built:
antora bitwarden-cli create-cycle-app dat emojione fast-cli gtop hueadm image_optim iosevka joplin lessc pulp python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.oauthenticator python38Packages.jupyterhub python38Packages.jupyterhub-ldapauthenticator python38Packages.oauthenticator sage sageWithDoc shout sloc styx thelounge triton twemoji-color-font wasm-text-gen
```

But apparently lumo already doesn't build.
