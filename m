From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Thu, 02 Nov 2017 19:35:56 +0000
Message-ID: <31110.c341534395@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#issuecomment-341534395
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg what are your thoughts on the extra platform? Keep it, or should the existing `beaglebone` platform use the `defconfig` from the platform-specific kernel, like the RPi platforms do?
