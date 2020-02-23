From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: Fix pulseaudio tmpfiles structure
Date: Sun, 23 Feb 2020 12:25:32 +0000
Message-ID: <80274.c590063311@nixpkgs.nixlore.dev>
In-Reply-To: <80274@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274#issuecomment-590063311
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a clean vm and looked for the file
```
[root@nixos:/run/gdm/.config/pulse]# ll
total 20
-rw------- 1 gdm  gdm  108 Feb 23 12:22 8169178e55f3457b8553dd899e413214-card-database.x86_64-pc-linux-gnu.simple
-rw------- 1 gdm  gdm    1 Feb 23 12:22 8169178e55f3457b8553dd899e413214-default-sink
-rw------- 1 gdm  gdm    1 Feb 23 12:22 8169178e55f3457b8553dd899e413214-default-source
-rw------- 1 gdm  gdm  459 Feb 23 12:22 8169178e55f3457b8553dd899e413214-device-volumes.x86_64-pc-linux-gnu.simple
-rw------- 1 gdm  gdm  256 Feb 23 12:22 cookie
lrwxrwxrwx 1 root root  54 Feb 23 12:22 default.pa -> /nix/store/df6p9q81pjrv73ijq7yzvprmp2xpiggi-default.pa
```
