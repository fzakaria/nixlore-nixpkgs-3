From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.videoDrivers allows arbitrary value
Date: Sat, 08 Jun 2019 13:44:05 +0000
Message-ID: <62860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62860
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
  services.xserver = {
    #videoDrivers = [ "nvidia" ];
    videoDrivers = [ "aoeueoeuo8euoarue8euoa8" ];
```

The above would 'work' fine - a `nixos-rebuild switch` reports no errors, when really it should report an error?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62860
