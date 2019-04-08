From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.2.3 -> 1.2.4
Date: Mon, 08 Apr 2019 07:41:13 +0000
Message-ID: <58671.c480720210@nixpkgs.nixlore.dev>
In-Reply-To: <58671@nixpkgs.nixlore.dev>
References: <58671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58671#issuecomment-480720210
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flatpak test fails locally with:
```
FAIL: flatpak/testcommon.test (Child process killed by signal 6)
FAIL: flatpak/test-extensions.sh.test (Child process exited with code 1)
```
but the same failures occur on Hydra with current version, so this is not a regression.
