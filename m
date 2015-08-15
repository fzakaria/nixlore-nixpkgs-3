From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: Don't enable vbox guest via deprecated option
Date: Sat, 15 Aug 2015 14:38:48 +0000
Message-ID: <9264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9264
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids this warning when running `nixos-rebuild switch`:

```
building Nix...
building the system configuration...
trace: Obsolete option `services.virtualboxGuest.enable' is used. It was renamed to `virtualisation.virtualbox.guest.enable'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9264
base-commit: 7cd6b3cf7666455319769ff7c863ab8a08a1720e
