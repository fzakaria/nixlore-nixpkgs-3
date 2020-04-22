From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 22 Apr 2020 08:12:32 +0000
Message-ID: <84233.rc412768240@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#discussion_r412768240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/fedora-pipewire.patch b/pkgs/applications/networking/browsers/firefox/fedora-pipewire.patch
> @@ -0,0 +1,473 @@
> +diff --git a/config/system-headers.mozbuild b/config/system-headers.mozbuild

Not required if you use `fetchpatch`.
