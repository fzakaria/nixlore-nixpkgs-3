From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run nix-shell
Date: Wed, 11 Mar 2020 05:13:25 +0000
Message-ID: <82149.c597447886@nixpkgs.nixlore.dev>
In-Reply-To: <82149@nixpkgs.nixlore.dev>
References: <82149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82149#issuecomment-597447886
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thank you for your reply.

As for the main installation, I do have extensive .bashrc but for a new install, in VM I didn't change anything in the user's home directory. Only changes in VM is in /etc/nixos/configuration.nix.
Even If I am disabling completely any .bashrc file the issue persists.

```
la -la
total 16K
drwx------ 3 mudrii users 4.0K Mar 10 15:52 .
drwxr-xr-x 3 root   root  4.0K Mar 10 02:31 ..
drwxr-xr-x 2 mudrii users 4.0K Mar 10 15:52 .nix-defexpr
-rw------- 1 mudrii users 1.6K Mar 11 03:46 .bash_history
lrwxrwxrwx 1 mudrii users   45 Mar 10 15:52 .nix-profile -> /nix/var/nix/profiles/per-user/mudrii/profile

```
