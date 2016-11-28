From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file_cmds: init at 264.1.1
Date: Mon, 28 Nov 2016 04:03:26 +0000
Message-ID: <20676.c263179042@nixpkgs.nixlore.dev>
In-Reply-To: <20676@nixpkgs.nixlore.dev>
References: <20676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20676#issuecomment-263179042
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

file_cmds provides a lot of the same commands provided by GNU coreutils. Currently the commands are:

- **chflags** (not in coreutils)
- chmod
- chown
- cksum
- compress
- cp
- dd
- df
- du
- gzip
- install
- **ipcrm** (not in coreutils)
- ln
- ls
- mkdir
- mkfifo
- mknod
- mv
- pathchk
- **pax** (not in coreutils)
- rm
- rmdir
- stat
- touch

Some of the ones that are in coreutils have differences in options from their coreutils equivalent so they may still be useful. I'm mainly interested in ```chflags``` which isn't available anywhere else.
