From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Mon, 19 Jun 2017 17:08:17 +0000
Message-ID: <26710.c309504695@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-309504695
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the [IOPMLibPrivate.h](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix#L19) is causing this, I'm not sure why it's not copied over like some of the other headers.
