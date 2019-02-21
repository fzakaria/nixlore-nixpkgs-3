From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.31.1 -> 2.32
Date: Thu, 21 Feb 2019 02:13:44 +0000
Message-ID: <55485.c465833766@nixpkgs.nixlore.dev>
In-Reply-To: <55485@nixpkgs.nixlore.dev>
References: <55485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55485#issuecomment-465833766
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill here is the error I get building coreutils on x86_64-linux with this change:

```
mkdir: cannot change permissions of 'parent/sub': Function not implemented
parent/sub: expected d-wx--x-w-, got d-wx----w-
mkdir: cannot change permissions of 'parent/sub': Function not implemented
parent/sub: expected d-wx--x-w-, got d-wx----w-
FAIL tests/mkdir/perm.sh (exit status: 1)
```

It could be the machine though. I'd be interested in seeing if anyone else has the same issue.
