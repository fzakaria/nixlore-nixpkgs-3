From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs not starting
Date: Wed, 01 Nov 2017 12:26:15 +0000
Message-ID: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Okt 31 12:56:30 lucy systemd[1]: Starting IPFS Daemon...
Okt 31 12:56:30 lucy ipfs-pre-start[6162]: Lockfiles have been removed.
Okt 31 12:56:30 lucy ipfs-pre-start[6162]: Error: leveldb: manifest corrupted (field 'comparer'): missing [file=MANIFEST-000321]
Okt 31 12:56:30 lucy systemd[1]: ipfs.service: Control process exited, code=exited status=1
Okt 31 12:56:30 lucy systemd[1]: Failed to start IPFS Daemon.
Okt 31 12:56:30 lucy systemd[1]: ipfs.service: Unit entered failed state.
Okt 31 12:56:30 lucy systemd[1]: ipfs.service: Failed with result 'exit-code'.
Okt 31 12:56:31 lucy systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Okt 31 12:56:31 lucy systemd[1]: Stopped IPFS Daemon.
Okt 31 12:56:31 lucy systemd[1]: ipfs.service: Start request repeated too quickly.
Okt 31 12:56:31 lucy systemd[1]: Failed to start IPFS Daemon.
Okt 31 12:56:31 lucy systemd[1]: ipfs.service: Unit entered failed state.
Okt 31 12:56:31 lucy systemd[1]: ipfs.service: Failed with result 'exit-code'.
```

### Steps to reproduce

Not sure.

## Technical details

* System: 18.03pre118631.66b63d2f5a (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre118631.66b63d2f5a"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31084
