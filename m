From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in GNOME 3.12 causes endless password prompt loop
Date: Mon, 23 Jun 2014 16:40:00 +0000
Message-ID: <2908.c46869621@nixpkgs.nixlore.dev>
In-Reply-To: <2908@nixpkgs.nixlore.dev>
References: <2908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2908#issuecomment-46869621
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be something related to share/polkit-1/actions/org.gnome.settings-daemon.plugins.power.policy in the gnome-settings-daemon out path.
