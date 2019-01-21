From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enable i3pystatus tests
Date: Mon, 21 Jan 2019 06:58:59 +0000
Message-ID: <54409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54409
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to update/run i3pystatus tests that rely on pulseaudio. Upon install, I get:
```
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
error: libpulse.so.0: cannot open shared object file: No such file or directory
```
It says here https://freedesktop.org/software/pulseaudio/doxygen/ that pkg-config files should be provided yet I could not find them in /nix/store/j94m58hwh98whjnwz4snfji3pjg3yb9a-libpulseaudio-12.2 (current nixos-unstable).
The package seems kinda complex so I prefer to leave it to maintainers @lovek323 @wkennington .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54409
