From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-gtk-config: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Sat, 14 Apr 2018 18:40:09 +0000
Message-ID: <38919.c381350619@nixpkgs.nixlore.dev>
In-Reply-To: <38919@nixpkgs.nixlore.dev>
References: <38919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38919#issuecomment-381350619
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info

So adding wrapGAppsHook to native build inputs of kde-gtk-config should be enough?
