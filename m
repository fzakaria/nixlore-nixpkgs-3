From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Mon, 04 Feb 2019 22:57:46 +0000
Message-ID: <55191.c460447041@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-460447041
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update: just tried to firejail Retroarch. It SIGSEGV as soon as it generated  the window. Tried changing Retroarch to use the Vulkan driver, and then it started to work under firejail. So, OpenGL and firejail don't mix well, but Vulkan and firejail do, somehow.
