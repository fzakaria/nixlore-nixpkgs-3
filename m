From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 30 May 2021 20:06:27 +0000
Message-ID: <69414.c851054222@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-851054222
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the vague inquiry.  I was referring to my question here `https://discourse.nixos.org/t/extra-container-run-declarative-containers-without-full-system-rebuilds/511/23` and why it wasn't possible to do `nixos-container --user create foo --config` or `--user start/stop` and requiring elevated privileges for container creation/management. 

For some reason, I was under the impression that `systemd-nspawn` allows for the creation of unprivileged containers
