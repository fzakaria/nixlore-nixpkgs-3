From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Thu, 07 May 2020 03:03:30 +0000
Message-ID: <85169.c625001952@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-625001952
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, icons seem to be acting weird. On my laptop (i3, no desktop environment):

inkscape 92.4 (build from `master@{2 days ago}`): everything normal  
inkscape 92.5: crashes immediately (`Gtk::IconThemeError`)  
inkscape 1.0: starts but all icons are blank (but otherwise inkscape looks beautiful)

I have `gnome3.adwaita-icon-theme` in my `environment.systemPackages`.
