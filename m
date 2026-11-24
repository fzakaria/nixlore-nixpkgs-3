From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Tue, 24 Nov 2026 11:00:23 +0000
Message-ID: <584562.c7129529741@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7129529741
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124110023.yhjON4TNZ-64uiekRyS110ID3FJUnOhxlGT2vBVc5g4@z>

Rebuilt. Here is what appeared on the terminal (stderr I guess?) when visiting https://get.webgl.org again:

> 132734.738 Compositor(3736651): vkCreateInstance returned -9
> 132734.738 Compositor(3736651): Vulkan context creation failed: Application instance creation failed
> qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.ladybird.Ladybird'")
> ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
> ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
> 132760.087 Compositor(3736651): Failed to initialize EGL
> ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
> ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
> 132760.088 Compositor(3736651): Failed to initialize EGL
> ATTENTION: default value of option mesa_glthread overridden by environment.
