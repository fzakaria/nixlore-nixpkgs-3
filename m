From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:11:58 +0000
Message-ID: <48637.rc226482360@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226482360
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/wingpanel-indicators/applications-menu/bc.patch b/pkgs/desktops/elementary/wingpanel-indicators/applications-menu/bc.patch
> @@ -0,0 +1,42 @@
> [...]
> +-                                                                    register_plugin,
> +-                                                                    Environment.find_program_in_path ("bc") != null,
> +-                                                                    _("bc is not installed"));
> ++                                                                    register_plugin);
> +         }
> + 
> +         static construct {
> +@@ -65,7 +63,7 @@ namespace Synapse {

Could you drop the white-space change hunks?
