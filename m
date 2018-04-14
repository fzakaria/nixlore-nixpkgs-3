From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-gtk-config: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Sat, 14 Apr 2018 11:07:02 +0000
Message-ID: <38919.c381321536@nixpkgs.nixlore.dev>
In-Reply-To: <38919@nixpkgs.nixlore.dev>
References: <38919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38919#issuecomment-381321536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run application trying to access `GSettings`, it needs to have the necessary schemas in `XDG_DATA_DIRS`. See https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-370205727 and the commit below that for more info.
