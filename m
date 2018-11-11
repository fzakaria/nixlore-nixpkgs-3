From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.81.5 -> 0.82.0
Date: Sun, 11 Nov 2018 10:02:25 +0000
Message-ID: <50166.c437657162@nixpkgs.nixlore.dev>
In-Reply-To: <50166@nixpkgs.nixlore.dev>
References: <50166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50166#issuecomment-437657162
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know of a NixOS user who's running Home Assistant to control ZWave devices and might be able to test this?

I'm probably able to test it whenever you have it packaged up. My box that I run hass on with my openzwave is a raspberry though so it may take some time to build things if it needs building because I don't have any hydra or nixops set up for that yet.

My system is running on 18.09 stable, but it should be easy to test without changing too much since the modules supports specifying which hass-package to use.
