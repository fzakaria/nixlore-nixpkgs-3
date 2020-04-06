From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Mon, 06 Apr 2020 07:48:49 +0000
Message-ID: <83485.c609632415@nixpkgs.nixlore.dev>
In-Reply-To: <83485@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#issuecomment-609632415
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli As stated in the GNOME 3.36 PR (#81626), Pipewire 0.3+ is needed for mutter 3.36+, but I don't know if GNOME 3.36 will be backported to nixos 20.03.

But on a more personal level, I'm not really comfortable shipping this to stable without having seen for myself that it works ^^
