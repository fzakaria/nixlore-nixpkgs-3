From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sat, 05 Dec 2015 17:09:08 +0000
Message-ID: <10950.c162223977@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-162223977
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seeing this with intel:

```
cp: cannot create regular file ‘/home/jakob/.local/share/Steam/bootstrap.tar.xz’: Permission denied
Running Steam on nixos 16.03.git.c828102 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0_client)
libGL error: failed to open drm device: Permission denied
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```
