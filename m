From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request (or bug?): make "enable allowUnfree" more clean about where $HOME is
Date: Wed, 30 Nov 2022 19:15:52 +0000
Message-ID: <66702.c1332619548@nixpkgs.nixlore.dev>
In-Reply-To: <66702@nixpkgs.nixlore.dev>
References: <66702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66702#issuecomment-1332619548
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't possible technically. The only option we have at figuring out the home is the `$HOME` env var which we can get via Nix but that doesn't get updated when ran with sudo.
