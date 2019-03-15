From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Fri, 15 Mar 2019 11:30:56 +0000
Message-ID: <37864.c473252248@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-473252248
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But which path should I use with the `nix-store`-call?
- I've uninstalled all programs referencing the path, `/home/user/.nix-profile/bin/../lib/qt-5.10` points to, but this did not help.
- In `/home/user/.nix-profile/bin/../lib/qt-5.11`, there are many symlinks, pointing to many different nix-store-paths.

By the way: I've upgraded all packages, but the problem still exists.
