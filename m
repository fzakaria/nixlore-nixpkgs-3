From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: module python-magic is not available
Date: Thu, 22 Apr 2021 05:52:06 +0000
Message-ID: <13612.c824559047@nixpkgs.nixlore.dev>
In-Reply-To: <13612@nixpkgs.nixlore.dev>
References: <13612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13612#issuecomment-824559047
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to go ahead and close this since it seems to be working fine at this time, it was marked stale nearly a year ago with no comments since, and I see [there have been fixes to `python_magic` recently that reference `libmagic`](https://github.com/NixOS/nixpkgs/pull/115260).

```sh
s3cmd put test.sh s3://bucket-test/test.sh
upload: 'test.sh' -> 's3://bucket-test/test.sh'  [1 of 1]
 53 of 53   100% in    0s   190.01 B/s  done
```

If someone is still able to repro please show what command triggers it and what Nix channel you're on.
