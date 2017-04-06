From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail: Error: cannot establish communication with the parent, exiting...
Date: Thu, 06 Apr 2017 18:50:54 +0000
Message-ID: <24542.c292274660@nixpkgs.nixlore.dev>
In-Reply-To: <24542@nixpkgs.nixlore.dev>
References: <24542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24542#issuecomment-292274660
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure:
[milan@nixos nixpkgs]$ firejail --noprofile --whitelist=~/.nix-profile firefox                                                                                                                                 /etc/nixos/nixpkgs
Parent pid 17347, child pid 17351
Error: invalid whitelist path /home/milan/.nix-profile
Error: cannot establish communication with the parent, exiting...

Success:
[milan@nixos nixpkgs]$ firejail --noprofile firefox                                                                                                                                                            /etc/nixos/nixpkgs
Parent pid 17559, child pid 17560
Child process initialized
