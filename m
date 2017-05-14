From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No ipfs repo found after nixos-rebuild
Date: Sun, 14 May 2017 11:10:13 +0000
Message-ID: <25759.c301305289@nixpkgs.nixlore.dev>
In-Reply-To: <25759@nixpkgs.nixlore.dev>
References: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759#issuecomment-301305289
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mai 13 15:43:49 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:49 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:49 terry systemd[1]: Failed to start IPFS Daemon.
Mai 13 15:43:49 terry systemd[1]: ipfs.service: Start request repeated too quickly.
Mai 13 15:43:49 terry systemd[1]: Stopped IPFS Daemon.
Mai 13 15:43:49 terry systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Mai 13 15:43:48 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:48 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:48 terry systemd[1]: ipfs.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 15:43:48 terry systemd[1]: Started IPFS Daemon.
Mai 13 15:43:48 terry systemd[1]: Stopped IPFS Daemon.
Mai 13 15:43:48 terry systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Mai 13 15:43:47 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:47 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:47 terry systemd[1]: ipfs.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 15:43:47 terry systemd[1]: Started IPFS Daemon.
Mai 13 15:43:47 terry systemd[1]: Stopped IPFS Daemon.
Mai 13 15:43:47 terry systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Mai 13 15:43:45 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:45 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:45 terry systemd[1]: ipfs.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 15:43:45 terry systemd[1]: Started IPFS Daemon.
Mai 13 15:43:45 terry systemd[1]: Stopped IPFS Daemon.
Mai 13 15:43:45 terry systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Mai 13 15:43:44 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:44 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:44 terry systemd[1]: ipfs.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 15:43:44 terry systemd[1]: Started IPFS Daemon.
Mai 13 15:43:44 terry systemd[1]: Stopped IPFS Daemon.
Mai 13 15:43:44 terry systemd[1]: ipfs.service: Service hold-off time over, scheduling restart.
Mai 13 15:43:43 terry systemd[1]: ipfs.service: Failed with result 'exit-code'.
Mai 13 15:43:43 terry systemd[1]: ipfs.service: Unit entered failed state.
Mai 13 15:43:43 terry systemd[1]: ipfs.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 15:43:43 terry ipfs[24381]: please run: 'ipfs init'
Mai 13 15:43:43 terry ipfs[24381]: Error: no IPFS repo found in /var/lib/ipfs.
Mai 13 15:43:43 terry ipfs[24381]: Initializing daemon...
Mai 13 15:43:43 terry systemd[1]: Started IPFS Daemon.
```
