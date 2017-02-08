From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 02:33:01 +0000
Message-ID: <14680.c278211544@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278211544
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New error:
```
copying NixOS/Nixpkgs sources...

*** Copying ‘/nix/store/gmakdl3svnnrsp9glv525990ix1iysjc-nixos-16.09.1647.ff7777b’ from ‘/tmp/root/nix/store/gmakdl3svnnrsp9glv525990ix1iysjc-nixos-16.09.1647.ff7777b’

created 1 symlinks in user environment
finalising the installation...
Failed to check file system type of "/boot": No such file or directory
Traceback (most recent call last):
  File "/nix/store/cfl6jcwzz3gi3bfdh151hkyaj4hx1sdg-systemd-boot-builder.py", line 102, in <module>
    subprocess.check_call(["/nix/store/41psl3b534rdwl2nva0ljs7mmjly14b7-systemd-231/bin/bootctl", "--path=/boot", "install"])
  File "/nix/store/a21ahiimxzb3gc9vgdvxqlv4p4n5iph8-python-2.7.13/lib/python2.7/subprocess.py", line 186, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/41psl3b534rdwl2nva0ljs7mmjly14b7-systemd-231/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1
```
This is the same output I got when trying to use nixos-in-place.
