From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Basic Declaritive Network Configuration in wpa_supplicant Service
Date: Tue, 05 Jan 2016 14:50:41 +0000
Message-ID: <12015.c169021244@nixpkgs.nixlore.dev>
In-Reply-To: <12015@nixpkgs.nixlore.dev>
References: <12015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12015#issuecomment-169021244
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break some test evaluation: http://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

```
in job ‘tested’:
The unique option `systemd.services.wpa_supplicant.description' is defined multiple times, in `/nix/store/17l7cmx1p5s8yq05jk2cf5dg0mws960w-git-export/nixos/modules/services/networking/wpa_supplicant.nix' and `/nix/store/17l7cmx1p5s8yq05jk2cf5dg0mws960w-git-export/nixos/modules/system/upstart/upstart.nix'.
```
