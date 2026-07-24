From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todo-tree: init at 5.0.0
Date: Fri, 24 Jul 2026 22:33:22 +0000
Message-ID: <544510.rc3648534502@nixpkgs.nixlore.dev>
In-Reply-To: <544510.patch.9a43a94380b8@nixpkgs.nixlore.dev>
References: <544510@nixpkgs.nixlore.dev> <544510.patch.9a43a94380b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544510#discussion_r3648534502
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260724223322.PAHTWJKec-BXiKGCD1MKMAXCxjJatmzHrd11wUEvepg@z>

> diff --git a/pkgs/by-name/to/todo-tree/package.nix b/pkgs/by-name/to/todo-tree/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command-line tool to find and display TODO-style comments in your codebase";
> +    homepage = "https://github.com/atrtde/todo-tree";
> +    changelog = "https://github.com/atrtde/todo-tree/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
or whatever its name was
