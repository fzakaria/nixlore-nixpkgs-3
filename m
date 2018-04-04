From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: Update SHA and add rev to prevent breakage
Date: Wed, 04 Apr 2018 16:10:48 +0000
Message-ID: <38436.c378656841@nixpkgs.nixlore.dev>
In-Reply-To: <38436@nixpkgs.nixlore.dev>
References: <38436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38436#issuecomment-378656841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38436&attempt_id=45638cda-b0c0-4bd3-a09f-1add281ce178)

The following builds were skipped because they don't evaluate on x86_64-linux: firmware-linux-nonfree

Partial log (click to expand)
```
Cannot nix-instantiate `firmware-linux-nonfree' because:
error: attribute 'firmware-linux-nonfree' in selection path 'firmware-linux-nonfree' not found

```
