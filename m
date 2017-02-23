From: "yamad" <yamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: 3.2.4 -> 3.3.2
Date: Thu, 23 Feb 2017 19:17:28 +0000
Message-ID: <22817.c282091736@nixpkgs.nixlore.dev>
In-Reply-To: <22817@nixpkgs.nixlore.dev>
References: <22817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22817#issuecomment-282091736
X-GitHub-Login: yamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. Resolves issues with this older pull request https://github.com/NixOS/nixpkgs/pull/20704 .

The "--with-system*" configure flags are deprecated in 3.3.2, so it makes sense to remove them from the `default.nix`.

This builds a functioning R on my macOS 10.11.6 machine, although this update does not solve what seems to be a longer standing issue that no interactive graphical device (x11, quartz,...) is available in the macOS build.
