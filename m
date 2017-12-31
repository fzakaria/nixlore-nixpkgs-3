From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.2 -> 1.7.3
Date: Sun, 31 Dec 2017 13:31:33 +0000
Message-ID: <33206.c354603944@nixpkgs.nixlore.dev>
In-Reply-To: <33206@nixpkgs.nixlore.dev>
References: <33206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33206#issuecomment-354603944
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to build this fails for me:
```
installing
/tmp/nix-build-udiskie-1.7.3.drv-0/source/dist /tmp/nix-build-udiskie-1.7.3.drv-0/source
Processing ./udiskie-1.7.3-py2-none-any.whl
Collecting PyYAML (from udiskie==1.7.3)
  Could not find a version that satisfies the requirement PyYAML (from udiskie==1.7.3) (from versions: )
No matching distribution found for PyYAML (from udiskie==1.7.3)
```
