From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.9.1 -> 5.9.3
Date: Mon, 27 Nov 2017 09:51:51 +0000
Message-ID: <32100.rc153148161@nixpkgs.nixlore.dev>
In-Reply-To: <32100.rc153147422@nixpkgs.nixlore.dev>
References: <32100@nixpkgs.nixlore.dev> <32100.rc153147422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32100#discussion_r153148161
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redis-desktop-manager/breakpad_ucontext.patch b/pkgs/applications/misc/redis-desktop-manager/breakpad_ucontext.patch
> @@ -0,0 +1,223 @@
> +Submodule 3rdparty/gbreakpad contains untracked content

Backport of an upstream patch. Do I need to insert Copyright?
