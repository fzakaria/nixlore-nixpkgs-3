From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Sat, 01 Sep 2018 10:42:19 +0000
Message-ID: <45666.c417849802@nixpkgs.nixlore.dev>
In-Reply-To: <45666@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#issuecomment-417849802
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I install this with `nix-env`, it runs but the icons are missing  (I do have `hicolor-icon-theme` installed), and if I click any button it crashes with
```
(pdftag:2713): GLib-GIO-CRITICAL **: 12:39:19.985: g_app_info_get_name: assertion 'G_IS_APP_INFO (appinfo)' failed
(pdftag:2713): GLib-GIO-ERROR **: 12:39:21.963: No GSettings schemas are installed on the system
```

Not sure if it is a bug in this package, or just a defective setup on my system.
