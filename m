From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdegraphics-thumbnailers: Add patch for thumbnail.so hang.
Date: Fri, 24 Apr 2020 11:23:26 +0000
Message-ID: <85494.rc414499988@nixpkgs.nixlore.dev>
In-Reply-To: <85494@nixpkgs.nixlore.dev>
References: <85494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85494#discussion_r414499988
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdegraphics-thumbnailers-fix-hang.patch b/pkgs/applications/kde/kdegraphics-thumbnailers-fix-hang.patch
> @@ -0,0 +1,31 @@
> +diff --git a/ps/gscreator.cpp b/ps/gscreator.cpp

Could we fetch this from Phabricator using `fetchpatch`, instead of including it in the Nixpkgs tree?
