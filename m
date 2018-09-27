From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse-platform, eclipse-sdk: 4.8 -> 4.9
Date: Thu, 27 Sep 2018 18:12:51 +0000
Message-ID: <47434.c425191405@nixpkgs.nixlore.dev>
In-Reply-To: <47434@nixpkgs.nixlore.dev>
References: <47434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47434#issuecomment-425191405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47434&attempt_id=af0714ee-6799-4009-8f7d-71766147482f)

Attempted: eclipses.eclipse-platform, eclipses.eclipse-sdk, eclipses.plugins.jdt

The following builds were skipped because they don't evaluate on x86_64-linux: list

Partial log (click to expand)
```
eclipse/plugins/org.eclipse.ui.intro.universal_3.3.300.v20180821-0700.jar
eclipse/plugins/org.hamcrest.core.source_1.3.0.v20180420-1519.jar
eclipse/plugins/org.eclipse.jdt.doc.isv_3.14.100.v20180905-0558.jar
eclipse/plugins/org.apache.commons.jxpath.source_1.3.0.v200911051830.jar
eclipse/plugins/org.eclipse.equinox.launcher_1.5.100.v20180827-1352.jar
eclipse/plugins/org.eclipse.equinox.p2.metadata.repository_1.3.100.v20180822-1302.jar
eclipse/eclipse.ini
eclipse/dropins/
eclipse/readme/
eclipse/readme/readme_eclipse.html
```
