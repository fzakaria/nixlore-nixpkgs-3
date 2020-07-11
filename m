From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Sat, 11 Jul 2020 07:49:32 +0000
Message-ID: <86730.c657010449@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-657010449
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one more bug about environment and gnome+wayland: https://github.com/NixOS/nixpkgs/issues/90201 .

And regarding environment setup differences between X11 and Wayland, TZDIR is available in the Sway session. What is the difference between wayland gnome-shell and sway in regard to how the session is started?
