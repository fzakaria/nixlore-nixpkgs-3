From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Fri, 25 Jan 2019 11:16:05 +0000
Message-ID: <14168.c457540906@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-457540906
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome-settings-daemon currently has a merge request to turn it into a systemd user unit  https://gitlab.gnome.org/GNOME/gnome-settings-daemon/merge_requests/27 as part of the SystemdUser initiative.  Perhaps this will help. https://wiki.gnome.org/Initiatives/SystemdUser
