From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Sun, 11 Sep 2016 20:32:21 +0000
Message-ID: <18209.c246202704@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246202704
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar any ideas about why mumble test fails on 32bit:

```
client2# Plugins: Failed to load libmumble.so.1.2.16: Cannot load library /nix/store/6jkv2vxyybgjw44ygni672a6qx5dzwss-mumble-1.2.16/lib/libmumble.so.1.2.16: (/nix/store/6jkv2vxyybgjw44ygni672a6qx5dzwss-mumble-1.2.16/lib/libmumble.so.1.2.16: undefined symbol: glPopClientAttrib)
```
