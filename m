From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Wed, 14 Mar 2018 02:19:47 +0000
Message-ID: <27050.c372882597@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-372882597
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switching to unstable phonon and phonon-backend-gstreamer pulled unstable gstreamer packages, but the backend problem stayed same.

Members at irc suggested that it may be involved with hardcoded paths in backends: https://bugs.kde.org/show_bug.cgi?id=340126
