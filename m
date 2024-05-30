From: "Wolf1098" <Wolf1098@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Thu, 30 May 2024 15:16:53 +0000
Message-ID: <32580.c2139902707@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-2139902707
X-GitHub-Login: Wolf1098
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if different issue, different distro, but this is what gnome gives me without your fix `AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer`, and then it works with the proposed 

> `env WEBKIT_DISABLE_COMPOSITING_MODE=1 gnome-control-center online-accounts`
