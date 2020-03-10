From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA freezes if xserver is not running
Date: Tue, 10 Mar 2020 18:14:57 +0000
Message-ID: <81359.c597236566@nixpkgs.nixlore.dev>
In-Reply-To: <81359@nixpkgs.nixlore.dev>
References: <81359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81359#issuecomment-597236566
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeDesforges Try it, I don't think it could hurt.

I'm not very familiar with all of this, but the docs for hardware.opengl.enable say that it's needed for 3d acceleration and is automatically turn on as a dependency of certain modules ( x11 & wayland WM's ). I'm assuming that it's set as "false" in your case since your not using x11.
