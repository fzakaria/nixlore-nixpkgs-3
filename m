From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 02:12:22 +0000
Message-ID: <17235.c235781173@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235781173
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On both my desktop and my VM, with `pkgs.qt5.qtquickcontrols` added to `environment.systemPackages`, all the above symptoms disappear and I can successfully use "Look and Feel" to switch to the "Breeze Dark" theme or use "Window Decorations" to switch to "Breeze".
