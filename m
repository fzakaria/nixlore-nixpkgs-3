From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin, python: nix-provided pip has trouble building some compiled packages in a virtualenv from within nix-shell
Date: Thu, 07 Feb 2019 19:48:57 +0000
Message-ID: <26876.c461570960@nixpkgs.nixlore.dev>
In-Reply-To: <26876@nixpkgs.nixlore.dev>
References: <26876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26876#issuecomment-461570960
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually got it working reasonably well, though I have been pragmatically commenting out `watchdog` when using macos - I'll try to remember to give it another go without that exclusion next time I'm at a mac.
