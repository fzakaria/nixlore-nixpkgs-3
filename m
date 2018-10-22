From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Mon, 22 Oct 2018 16:29:30 +0000
Message-ID: <41848.c431887890@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-431887890
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 09 Oct 2018 19:53:46 -0700, Matthieu Coudron <notifications@github.com> wrote:
> I get
> ```
> LANG=C mendeleydesktop                                                                                                                                                                                                                             ~/dotfiles
> Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
> Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
> Could not initialize GLX
> 
> ```
> on startup :'(

Sorry I haven't been able to look into this yet :(.

I have some good news: looks like there is a mendeley flatpak app
on flathub, and it appears to work great on NixOS! :D

(with appropriate configuration.nix value set)

Small note that might be obvious to others but wasn't to me:
data is put into `~/.var` apparently, so that's where the PDF's end up  :).

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-428420664Non-text part: text/html
