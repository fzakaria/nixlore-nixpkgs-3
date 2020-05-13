From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Wed, 13 May 2020 18:34:19 +0000
Message-ID: <86694.rc424649042@nixpkgs.nixlore.dev>
In-Reply-To: <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev> <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#discussion_r424649042
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +          libyamlcpp 
> +          libzip
> +          opencascade 
> +          podofo
> +          python3
> +          sqlite
> +          zeromq 
> +        ];

Incorrect indentation and trailing whitespace at the end of lines:

```diff
-        buildInputs = [ 
-          boost
-          cppzmq 
-          curl
-          epoxy
-          glm
-          gnome3.gtkmm
-          libgit2
-          librsvg
-          libuuid 
-          libyamlcpp 
-          libzip
-          opencascade 
-          podofo
-          python3
-          sqlite
-          zeromq 
-        ];
+  buildInputs = [
+    boost
+    cppzmq
+    curl
+    epoxy
+    glm
+    gnome3.gtkmm
+    libgit2
+    librsvg
+    libuuid
+    libyamlcpp
+    libzip
+    opencascade
+    podofo
+    python3
+    sqlite
+    zeromq
+  ];
```
