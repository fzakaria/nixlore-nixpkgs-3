From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk2 applications not themed in StumpWM
Date: Thu, 28 Apr 2016 21:36:55 +0000
Message-ID: <15051.c215570481@nixpkgs.nixlore.dev>
In-Reply-To: <15051@nixpkgs.nixlore.dev>
References: <15051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15051#issuecomment-215570481
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They also use Raleigh under GNOME 3. I have this in my nixos config:

```
  environment.variables = {
    GTK2_RC_FILES = "${pkgs.gnome_themes_standard}/share/themes/Adwaita/gtk-2.0/gtkrc";
  };
```
