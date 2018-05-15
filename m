From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe can't load module: modules.dep missing on linuxManualConfig
Date: Tue, 15 May 2018 09:35:22 +0000
Message-ID: <40485.c389105683@nixpkgs.nixlore.dev>
In-Reply-To: <40485@nixpkgs.nixlore.dev>
References: <40485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40485#issuecomment-389105683
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see on a stock kernel:
````
[tmtynkky@jetson:~]$ ls /run/current-system/kernel-modules/lib/modules/4.14.39/
kernel  modules.alias  modules.alias.bin  modules.builtin  modules.builtin.bin  modules.dep  modules.dep.bin  modules.devname  modules.order  modules.softdep  modules.symbols  modules.symbols.bin
````

Presumably `linuxManualConfig` is broken then.
