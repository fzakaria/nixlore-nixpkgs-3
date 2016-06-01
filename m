From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: pam_systemd: Failed to connect to system bus
Date: Wed, 01 Jun 2016 22:18:36 +0000
Message-ID: <15911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a freshly installed system I'm constantly thrown out of my session and presented with emergency mode.

```
pam_systemd(login:session): Failed to connect to system bus: Connection refused
```

A `nixos-rebuild switch` is not possible. 

I have the issue with both 16.03 and unstable. Possibly relevant is that I'm using gummiboot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15911
