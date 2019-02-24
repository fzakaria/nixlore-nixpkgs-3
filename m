From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Sun, 24 Feb 2019 12:23:55 +0000
Message-ID: <55320.rc259617901@nixpkgs.nixlore.dev>
In-Reply-To: <55320.rc259585609@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev> <55320.rc259585609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#discussion_r259617901
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-synapse.patch b/pkgs/servers/matrix-synapse/matrix-synapse.patch
> @@ -1,20 +0,0 @@
> [...]
> ---- a/setup.py
> -+++ b/setup.py
> -@@ -92,6 +92,6 @@ setup(
> -     include_package_data=True,
> -     zip_safe=False,
> -     long_description=long_description,
> --    scripts=["synctl"] + glob.glob("scripts/*"),
> -+    scripts=["synctl", "homeserver"] + glob.glob("scripts/*"),

https://github.com/matrix-org/synapse/issues/1075
