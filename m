From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam no longer works
Date: Thu, 18 Apr 2019 17:41:31 +0000
Message-ID: <30599.c484608292@nixpkgs.nixlore.dev>
In-Reply-To: <30599@nixpkgs.nixlore.dev>
References: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599#issuecomment-484608292
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I ran into after steam trying to upgrade itself:

```
Running Steam on nixos 19.09.git.536c72a 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory '/nix/store/1fgjq66g92s298yjrdv3in84wzwjhv7q-steam-fhs/steamrt/pinned_libs_32': Read-only file system
mkdir: cannot create directory '/nix/store/1fgjq66g92s298yjrdv3in84wzwjhv7q-steam-fhs/steamrt/pinned_libs_64': Read-only file system
internal error: /steamrt/setup.sh is missing, this runtime is invalid or corrupted
```
