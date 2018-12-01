From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Sat, 01 Dec 2018 02:32:23 +0000
Message-ID: <51229.rc238048914@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#discussion_r238048914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fedpkg/fedpkg-buildfix.diff b/pkgs/development/python-modules/fedpkg/fedpkg-buildfix.diff
> @@ -0,0 +1,17 @@
> +diff -ruN orig/setup.py new/setup.py

Could you remove this line and the dates from the next two? It will make for less changes when the patch is updated. Also the file does not fix build, so `fix-paths.patch` would be a better name.
