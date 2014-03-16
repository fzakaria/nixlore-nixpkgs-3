From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chromium: Add desktop entry.
Date: Sun, 16 Mar 2014 13:53:44 +0000
Message-ID: <1970.c37757616@nixpkgs.nixlore.dev>
In-Reply-To: <1970@nixpkgs.nixlore.dev>
References: <1970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1970#issuecomment-37757616
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it's not just the pkgs name, but also command-not-found. A "command-not-found chromium" should direct user to install the full thing with the desktop entry included. The only fix I can think of is for the wrapChromium to install a wrapper around the binary, and rename the chromium binary in the base package.
