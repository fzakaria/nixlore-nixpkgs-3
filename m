From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 17:47:46 +0000
Message-ID: <59293.rc274550982@nixpkgs.nixlore.dev>
In-Reply-To: <59293.patch.91bb962f0adf@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev> <59293.patch.91bb962f0adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#discussion_r274550982
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -3,9 +3,11 @@
>  , debugSupport ? false # Debugging
>  , guiSupport ? true, dbus ? null # GUI (disable to run headless)
>  , webuiSupport ? true # WebUI
> +, searchSupport ? true, python ? null # Search

Do not see the point in this option.
WebUI support - ok.
GUI/headless - ok.
Does anyone really would want the torrent without search support particularly.
