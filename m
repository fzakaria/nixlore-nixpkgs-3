From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhab: init at 2.5.9 and NixOS module [WIP]
Date: Sat, 28 Nov 2026 09:42:05 +0000
Message-ID: <63814.rc4726425584@nixpkgs.nixlore.dev>
In-Reply-To: <63814.patch.cd63cca51174@nixpkgs.nixlore.dev>
References: <63814@nixpkgs.nixlore.dev> <63814.patch.cd63cca51174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63814#discussion_r4726425584
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openhab/default.nix b/pkgs/servers/openhab/default.nix

```suggestion
        "https://openhab.jfrog.io/artifactory/libs-milestone-local/${path}"
```
download links for the .zip and .tar.gz are now at a new-ish URL it seems?
