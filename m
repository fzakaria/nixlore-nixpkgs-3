From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: 0.9.0 -> 0.9.1, fix build
Date: Wed, 19 Feb 2020 21:00:41 +0000
Message-ID: <80417.c588464212@nixpkgs.nixlore.dev>
In-Reply-To: <80417@nixpkgs.nixlore.dev>
References: <80417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80417#issuecomment-588464212
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What did you do to invoke the command? When running `nix-build -E 'with import ./. {}; waybar.override { pulseSupport = true; }'`, it results in the following derivation:

```
/nix/store/4a7ss18bwgn6biiggvmybx25cb9dfwzk-waybar-0.9.1
```

EDIT: are you sure you're building waybar on the correct branch? The patch you linked appears to be in 0.9.1 (https://github.com/Alexays/Waybar/commit/129713fe1b8986fb4722b8e439b16508f063b3e7).
