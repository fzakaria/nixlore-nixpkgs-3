From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 02 May 2020 17:20:12 +0000
Message-ID: <79370.c622986429@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-622986429
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for the review, I've addressed your suggestions and tested natively, cross build is still running.

If you're looking for mainline compatible overlays similar to `rasberrypi-fw` take a look at https://github.com/afaerber/dt-overlays 

While updating this I've realized it would be nice to have rPi specific modules and device tree overlays collected somewhere in nixpkgs but I'm not sure what would be a good namespace for those.
