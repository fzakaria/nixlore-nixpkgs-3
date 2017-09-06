From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix git subcommands reach out to $PATH with great impurity!
Date: Wed, 06 Sep 2017 21:54:01 +0000
Message-ID: <28986.c327622870@nixpkgs.nixlore.dev>
In-Reply-To: <28986@nixpkgs.nixlore.dev>
References: <28986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28986#issuecomment-327622870
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg are you on a Mac host or something else? The former is explicitly allowed in the EULA and you should just be able to fire up VMWare Fusion, Parallels, or VirtualBox and install macOS inside it using the normal procedure (pointed at the OS installer app; the process will vary a little depending on the hypervisor). I do it with VMWare Fusion. If instead you're on a different host machine, people have it working under qemu with e.g., https://github.com/kholia/OSX-KVM or https://www.contrib.andrew.cmu.edu/~somlo/OSXKVM/
