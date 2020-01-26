From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Sun, 26 Jan 2020 14:18:43 +0000
Message-ID: <78319.c578506090@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#issuecomment-578506090
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need `pkgs.darwin.apple_sdk.frameworks.Foundation` for this to work on macOS. There will also (probably) be hard-coded paths to the macOS SDK in the resulting executable.
