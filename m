From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Fri, 02 Feb 2018 14:06:42 +0000
Message-ID: <34508.c362595476@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-362595476
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They did occur using the latest live cd (17.09), but that's when trying to install my full config (which works on my other devices, so I don't think my config is the problem). I haven't tried installing basic nixos-generated config first with 17.09.

The whole process went like this:

-Downloaded the 17.09 graphical live cd, tried to install nixos with my config - failed.
-Tried 16.09 graphical medium which I had lying around, tried to install my config - failed.
-Tried to install nixos with default 16.09 nixos-generate-config configuration with everything uncommented except the kde desktop environment. Still failed.
-Tried the 17.09 installation with nixos-generate-config, and uncommenting everything except the desktop environment - SUCCESS.
-Once the install finished I booted it up, and proceeded to install my configuration and succeeded without problems.
