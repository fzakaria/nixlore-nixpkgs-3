From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd fails to install with a permission error
Date: Sat, 21 Feb 2015 10:08:51 +0000
Message-ID: <6470.c75365062@nixpkgs.nixlore.dev>
In-Reply-To: <6470@nixpkgs.nixlore.dev>
References: <6470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6470#issuecomment-75365062
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service in 14.12 runs as root (don't be confused, mpd runs as mpd user, but not defined in systemd).
