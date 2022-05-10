From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add release test for installing NixOS without internet connection
Date: Tue, 10 May 2022 04:38:36 +0000
Message-ID: <27255.c1121923604@nixpkgs.nixlore.dev>
In-Reply-To: <27255@nixpkgs.nixlore.dev>
References: <27255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27255#issuecomment-1121923604
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountering this issue trying to install a minimal system from a usb key without internet.

What i don't understand, is that the nix package build fails because of missing dependencies, yet nix and a set of packages are available on the install media. Are all dependencies included?

Is there a way to simply transfer available packages from the install media?
