From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.104.3 -> 0.106.5
Date: Wed, 04 Mar 2020 11:39:33 +0000
Message-ID: <81711.rc387612055@nixpkgs.nixlore.dev>
In-Reply-To: <81711.r368707743@nixpkgs.nixlore.dev>
References: <81711@nixpkgs.nixlore.dev> <81711.r368707743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81711#discussion_r387612055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/.mypy_cache/3.7/_ast.meta.json b/pkgs/servers/home-assistant/.mypy_cache/3.7/_ast.meta.json
> @@ -0,0 +1 @@
> +{"child_modules": [], "data_mtime": 1583319075, "dep_lines": [1, 2, 1, 1], "dep_prios": [10, 5, 5, 30], "dependencies": ["sys", "typing", "builtins", "abc"], "hash": "7f9a1300fce49504a4525500e177b442", "id": "_ast", "ignore_all": true, "interface_hash": "ec54856cff19e55bca6a63c8edf8b57c", "mtime": 1, "options": {"allow_redefinition": false, "allow_untyped_globals": false, "always_false": [], "always_true": [], "bazel": false, "check_untyped_defs": false, "disallow_any_decorated": false, "disallow_any_explicit": false, "disallow_any_expr": false, "disallow_any_generics": false, "disallow_any_unimported": false, "disallow_incomplete_defs": false, "disallow_subclassing_any": false, "disallow_untyped_calls": false, "disallow_untyped_decorators": false, "disallow_untyped_defs": false, "follow_imports": "normal", "follow_imports_for_stubs": false, "ignore_errors": false, "ignore_missing_imports": true, "local_partial_types": false, "mypyc": false, "new_semantic_analyzer": false, "no_implicit_optional": false, "platform": "linux", "plugins": [], "show_none_errors": true, "strict_equality": false, "strict_optional": true, "strict_optional_whitelist": null, "warn_no_return": true, "warn_return_any": false, "warn_unused_ignores": false}, "path": "/nix/store/hgrqa5b3xp08l1wj7apyhlbq4niq2v6c-python3-3.7.5-env/lib/python3.7/site-packages/mypy/typeshed/stdlib/3/_ast.pyi", "size": 9945, "suppressed": [], "version_id": "0.701"}

Please remove .mypy_cache
