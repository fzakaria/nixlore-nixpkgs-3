From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-power-manager: init at 3.26.0
Date: Thu, 01 Feb 2018 23:43:45 +0000
Message-ID: <34480.c362439224@nixpkgs.nixlore.dev>
In-Reply-To: <34480@nixpkgs.nixlore.dev>
References: <34480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34480#issuecomment-362439224
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @jtojnar; I've force pushed an update that addresses both comments.

Re removing `gsettings_desktop_schemas`; it still works on my environment.  But I wonder if that is only because I already have gnome3 installed.
