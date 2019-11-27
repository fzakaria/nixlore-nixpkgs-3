From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krohnkite: init at 0.5
Date: Wed, 27 Nov 2019 03:14:22 +0000
Message-ID: <74262.r323408090@nixpkgs.nixlore.dev>
In-Reply-To: <74262@nixpkgs.nixlore.dev>
References: <74262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74262#pullrequestreview-323408090
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails during install

```
building '/nix/store/wm5pjr3qhppacvjq4y3xjblqbz3la933-krohnkite-0.5.drv'...
unpacking sources
unpacking source archive /nix/store/9i2chn7id4hjj290x0cycfk31wzb5s89-source
source root is source
patching sources
configuring
no configure script, doing nothing
glibPreInstallPhase
installing
Error: Installation of /nix/store/9i2chn7id4hjj290x0cycfk31wzb5s89-source failed: No metadata file in package: /nix/store/9i2chn7id4hjj290x0cycfk31wzb5s89-source
builder for '/nix/store/wm5pjr3qhppacvjq4y3xjblqbz3la933-krohnkite-0.5.drv' failed with exit code 4
```
