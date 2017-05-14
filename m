From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No ipfs repo found after nixos-rebuild
Date: Sun, 14 May 2017 11:53:11 +0000
Message-ID: <25759.c301307181@nixpkgs.nixlore.dev>
In-Reply-To: <25759@nixpkgs.nixlore.dev>
References: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759#issuecomment-301307181
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After settings `dataDir`:

```
Mai 14 13:52:44 terry systemd[1]: Starting IPFS Initializer...
Mai 14 13:52:44 terry ipfs-init-start[3432]: initializing IPFS node at /var/lib/ipfs/.ipfs
Mai 14 13:52:44 terry ipfs-init-start[3432]: Error: ipfs configuration file already exists!
Mai 14 13:52:44 terry ipfs-init-start[3432]: Reinitializing would overwrite your keys.
Mai 14 13:52:44 terry systemd[1]: ipfs-init.service: Main process exited, code=exited, status=1/FAILURE
Mai 14 13:52:44 terry systemd[1]: Failed to start IPFS Initializer.
Mai 14 13:52:44 terry systemd[1]: ipfs-init.service: Unit entered failed state.
Mai 14 13:52:44 terry systemd[1]: ipfs-init.service: Failed with result 'exit-code'.
```
