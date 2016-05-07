From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable has an invalid sha256 hash
Date: Sat, 07 May 2016 11:32:31 +0000
Message-ID: <14961.c217630177@nixpkgs.nixlore.dev>
In-Reply-To: <14961@nixpkgs.nixlore.dev>
References: <14961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14961#issuecomment-217630177
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source of Google Chrome is defined by the Chromium package, which was already using it to extract its plugins from. So as far as I know, the source of this issues lies with the deb mirrors [as defined in update.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/update.nix) of the Chromium package.
