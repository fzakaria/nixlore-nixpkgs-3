From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Fri, 19 Nov 2021 13:44:00 +0000
Message-ID: <75867.c974084634@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-974084634
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or
```
programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.gnome.seahorse.out}/libexec/seahorse/ssh-askpass";
```
