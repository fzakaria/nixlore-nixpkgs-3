From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Sat, 18 May 2019 02:12:26 +0000
Message-ID: <60100.c493640783@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493640783
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I should use `services.xserver.displayManager.gdm.wayland = false` but I didn't see "wayland" when I clicked on the gear icon.

edit: and according to `loginctl show-session <SESSION_ID> -p Type` I was still on x11 when I selected gnome.
