From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake: glib.GError: Failed to contact configuration server
Date: Mon, 09 Apr 2018 09:40:36 +0000
Message-ID: <38634.c379694667@nixpkgs.nixlore.dev>
In-Reply-To: <38634@nixpkgs.nixlore.dev>
References: <38634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38634#issuecomment-379694667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to add `gnome2.GConf` to `services.dbus.packages`. Maybe some other steps from https://web.archive.org/web/20160911020058/https://nixos.org/wiki/Solve_GConf_errors_when_running_GNOME_applications will be needed.
