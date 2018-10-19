From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Fri, 19 Oct 2018 15:17:37 +0000
Message-ID: <31084.c431398540@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-431398540
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm...

```
$ sudo -u ipfs ipfs daemon --migrate
[sudo] Passwort für m: 
Initializing daemon...
Successfully raised file descriptor limit to 2048.
Found outdated fs-repo, migrations need to be run.
  => Looking for suitable fs-repo-migrations binary.
  => None found, downloading.
The migrations of fs-repo failed:
  no fs-repo-migration binary found for version 7: failed to check migrations version: fork/exec /tmp/go-ipfs-migrate591262889/fs-repo-migrations: no such file or directory
If you think this is a bug, please file an issue and include this whole log output.
  https://github.com/ipfs/fs-repo-migrations
Error: no fs-repo-migration binary found for version 7: failed to check migrations version: fork/exec /tmp/go-ipfs-migrate591262889/fs-repo-migrations: no such file or directory
```

I guess NixOS should do the migration automatically for me...
