From: "funsafemath" <funsafemath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-12-29
Date: Sun, 20 Dec 2026 07:53:18 +0000
Message-ID: <551946.c7882922773@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946#issuecomment-7882922773
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220075318.vcgSm6PhMdg7AT-Pky0fPCq-5NlKYYMsRriuaqGqLl8@z>

```nix
  env = {
    CROSVM_USE_SYSTEM_MINIGBM = true;
    CROSVM_USE_SYSTEM_VIRGLRENDERER = true;
  };
```
does nothing anymore, and looks like libepoxy and libdrm are not needed, libdrm is used by gfxstream feature, which is disabled
