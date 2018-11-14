From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 14 Nov 2018 13:48:01 +0000
Message-ID: <30582.c438667315@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-438667315
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it today, after updating the checksum (upstream frequently updates the checksums without bumping package version), and running the game caused the splash screen to pop up and then it crashed with the error:

```bash
/home/fusion809/Jagex/launcher/rs2client: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```
