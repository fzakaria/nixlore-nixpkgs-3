From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Thu, 02 Nov 2017 08:07:26 +0000
Message-ID: <31110.c341345767@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#issuecomment-341345767
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the instructions on the wiki for BeagleBone boards already have this covered. @dezgeg’s generic armv7l install image worked out of the box when I used it a few months ago. This kernel simply adds some functionality that upstream Linux doesn’t support on this hardware, mainly related to GPIO.

edit: but once this is merged, I can add a comment on the wiki explaining how to switch to this kernel.
