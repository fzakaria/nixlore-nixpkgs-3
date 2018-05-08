From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 08 May 2018 11:41:18 +0000
Message-ID: <40165.c387375010@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-387375010
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not with `sudo -i`

~~~~
[wizzup@ ~]$ sudo -i
[sudo] password for wizzup: 

[root@earth:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles

[root@earth:~]# logout
[wizzup@ ~]$ sudo nixos-rebuild switch 
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
[wizzup@ ~]$ 
~~~~
