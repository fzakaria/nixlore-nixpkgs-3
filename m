From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.3.3 -> 20.0.1
Date: Wed, 11 Mar 2020 16:00:38 +0000
Message-ID: <82324.c597718621@nixpkgs.nixlore.dev>
In-Reply-To: <82324@nixpkgs.nixlore.dev>
References: <82324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82324#issuecomment-597718621
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice any issues so far.

I did test a few rebuilds and replaced only the drivers in `/run/opengl-driver` on my test setup (AMD Radeon HD 6950 - tested Sway, i3, glxinfo, and glxgears).
