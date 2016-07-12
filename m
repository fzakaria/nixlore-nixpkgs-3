From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Tue, 12 Jul 2016 15:12:16 +0000
Message-ID: <8650.c232079173@nixpkgs.nixlore.dev>
In-Reply-To: <8650@nixpkgs.nixlore.dev>
References: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-232079173
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone try a LD_PRELOAD library that redirects the SDK directory? Or by some other means redirect accesse from that nix store path to $HOME?
