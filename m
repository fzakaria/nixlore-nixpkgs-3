From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Fri, 19 Oct 2018 12:37:31 +0000
Message-ID: <31084.c431348681@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-431348681
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more error output:

```
Okt 19 14:36:42 lucy gwgjpzjxay7sajppass4jjcwfiq1bfvy-unit-script-ipfs-pre-start[28697]: Lockfiles have been removed.
Okt 19 14:36:42 lucy gwgjpzjxay7sajppass4jjcwfiq1bfvy-unit-script-ipfs-pre-start[28697]: Error: ipfs repo needs migration
Okt 19 14:36:42 lucy systemd[1]: ipfs.service: Control process exited, code=exited status=1
Okt 19 14:36:42 lucy systemd[1]: ipfs.service: Failed with result 'exit-code'.
Okt 19 14:36:42 lucy systemd[1]: Failed to start IPFS Daemon.
-- Subject: Unit ipfs.service has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit ipfs.service has failed.
-- 
-- The result is RESULT.
```

from `journalctl -xe`

How to migrate the repository?
