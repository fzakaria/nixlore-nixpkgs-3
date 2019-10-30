From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Wed, 30 Oct 2019 13:22:49 +0000
Message-ID: <69037.c547899845@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-547899845
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error message is just a cosmetic problem. Lutris tries to find the system's Vulcan drivers (and can't). The game runners it uses to start games -- like WINE --, however, *do* find those drivers and work okay in my experience.
