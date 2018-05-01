From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Tue, 01 May 2018 14:39:56 +0000
Message-ID: <39665.c385686924@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-385686924
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep no issues in the regular environment.  DNS resolution works fine, as well, once rebooted into the fresh installation.

It is just in the nixos-enter environment right after installation, before reboot, that DNS doesn't want to work.
