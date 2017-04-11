From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mendeley: problems with read-only gconf path
Date: Tue, 11 Apr 2017 09:43:31 +0000
Message-ID: <24821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24821
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A recent update broke mendeleydesktop for me so I can't start it anymore.

### Steps to reproduce
```
$ mendeleydesktop 
Error setting value: Can't overwrite existing read-only value: Can't overwrite existing read-only value: Value for `/desktop/gnome/url-handlers/mendeley/command' set in a read-only source at the front of your configuration path
Error setting value: Can't overwrite existing read-only value: Can't overwrite existing read-only value: Value for `/desktop/gnome/url-handlers/mendeley/enabled' set in a read-only source at the front of your configuration path
```

## Technical details
* System: 17.03.917.12a39478fd (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.917.12a39478fd
* Channel: nixos https://nixos.org/channels/nixos-17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24821
