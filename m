From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Thu, 09 Apr 2020 14:12:15 +0000
Message-ID: <84542.rc406233907@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc406208270@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc406208270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r406233907
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/0001-startkde.patch b/pkgs/desktops/plasma-5/plasma-workspace/0001-startkde.patch
> @@ -48,22 +48,7 @@ index e0f7004..8ac41fd 100644
>   }
>   
>   QStringList allServices(const QLatin1String& prefix)
> -@@ -184,14 +184,6 @@ void runEnvironmentScripts()

This is not required anymore since https://github.com/KDE/plasma-workspace/commit/3c1a34a26dbdf7c123782746881d914cd47b27b6
