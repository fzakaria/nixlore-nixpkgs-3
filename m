From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terrascope: init at 1.1.0
Date: Sun, 20 Dec 2026 20:25:32 +0000
Message-ID: <573419.rc4994850073@nixpkgs.nixlore.dev>
In-Reply-To: <573419.patch.3db263829335@nixpkgs.nixlore.dev>
References: <573419@nixpkgs.nixlore.dev> <573419.patch.3db263829335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573419#discussion_r4994850073
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terrascope/package.nix b/pkgs/by-name/te/terrascope/package.nix

```suggestion
    description = "Braille-rendered terminal world map with live weather, aircraft, earthquakes, and day/night layers";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> `meta.description` must:
>
> - Be short, just one sentence.
> - Not start with the package name.
> - Not end with a period (or any punctuation for that matter).
