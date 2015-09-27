From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash: cannot create directory '/nix/store/...-bash-4.3-p42': File exist
Date: Sun, 27 Sep 2015 17:49:46 +0000
Message-ID: <10098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10098
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Darwin (OSX 10.10.5) with stdenvDarwinPure and using sandboxed (chroot = true) builds. Someone mentioned about "multiple-outputs" causing similar errors elsewhere?

How should I debug or provide more info?

```
mkdir: cannot create directory '/nix/store/3yk5qfadx9zbk58gfrk0i1n973dsxy40-bash-4.3-p42': File exists
builder for ‘/nix/store/1sfhavv67z00lfm80daaz5q2rpzxrz65-bash-4.3-p42.drv’ failed with exit code 1
error: build of ‘/nix/store/1sfhavv67z00lfm80daaz5q2rpzxrz65-bash-4.3-p42.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10098
