From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE auto mounting stopped working
Date: Thu, 19 Dec 2013 13:36:00 +0000
Message-ID: <1398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1398
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugged in USB3.0 32GB stick formatted with ext4 and it wasn't auto-mounted.

```
$ ps aux | grep udisk
499       2408  0.0  0.0 297120  3852 ?        Sl   Dec17   0:00 /nix/store/nlpdr7k0mkvja3jpkf5w0wwhfwycbjvd-gvfs-1.14.2/libexec/gvfs-udisks2-volume-monitor
root      2416  0.0  0.0 419396  4200 ?        Ssl  Dec17   0:01 /nix/store/fw8b3hwmm8zqljnhw463rbfzgdcikq4n-udisks-2.1.0/lib/udisks2/udisksd --no-debug
499       2637  0.0  0.0 296992  4288 ?        Sl   Dec18   0:00 /nix/store/nlpdr7k0mkvja3jpkf5w0wwhfwycbjvd-gvfs-1.14.2/libexec/gvfs-udisks2-volume-monitor
root     26317  0.0  0.0 110104  1092 pts/2    S+   14:34   0:00 grep udisk
```

```
$ nixos-version 
14.02pre35786.9fc5753 (Baboon)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1398
