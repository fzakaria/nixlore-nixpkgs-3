From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk fail
Date: Wed, 16 Apr 2014 19:39:20 +0000
Message-ID: <2295.c40642634@nixpkgs.nixlore.dev>
In-Reply-To: <2295@nixpkgs.nixlore.dev>
References: <2295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2295#issuecomment-40642634
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while back, I think we had a similar issue with the libreoffice open
dialog.

On Wed, Apr 16, 2014 at 8:25 PM, Arseniy Seroka notifications@github.comwrote:

> Trying to open "open dialog" to choose file and transmission-gtk falls
> with
> `(.transmission-gtk-wrapped:6677): GLib-GIO-CRITICAL **:
> g_settings_schema_source_lookup: assertion 'source != NULL' failed
> 
> (.transmission-gtk-wrapped:6677): GLib-GIO-ERROR **: No GSettings schemas
> are installed on the system
> [1] 6677 trace trap transmission-gtk
> `
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2295
> .
