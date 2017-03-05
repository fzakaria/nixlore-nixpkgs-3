From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Remove indention from program listings
Date: Sun, 05 Mar 2017 13:08:19 +0000
Message-ID: <23512.rc104312215@nixpkgs.nixlore.dev>
In-Reply-To: <23512.patch.87f57de8e579@nixpkgs.nixlore.dev>
References: <23512@nixpkgs.nixlore.dev> <23512.patch.87f57de8e579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23512#discussion_r104312215
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/xfce.xml b/nixos/doc/manual/configuration/xfce.xml
> @@ -87,15 +87,15 @@
> [...]
> 
>              This is caused by some needed GNOME services not running.
>              This is all fixed by enabling "Launch GNOME services on startup" in
>              the Advanced tab of the Session and Startup settings panel.
>              Alternatively, you can run this command to do the same thing.
>              <programlisting>
> -                $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
> +xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true

I think this needs to have a leading `$`.
