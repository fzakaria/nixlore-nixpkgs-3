From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 does not start with SDDM
Date: Sat, 29 Sep 2018 19:54:31 +0000
Message-ID: <24298.c425671499@nixpkgs.nixlore.dev>
In-Reply-To: <24298@nixpkgs.nixlore.dev>
References: <24298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24298#issuecomment-425671499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup: https://github.com/NixOS/nixpkgs/commit/fc035da4a4a39d860e0edea0c95c6ca2de79e889

You can explicitly disable it with `services.xserver.displayManager.gdm.enable = false`.  However, note that GNOME does not really support other DMs and some features (screen lock, IIRC) might be missing.
