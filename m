From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: Add paramiko as a propagated build input
Date: Mon, 13 Jan 2020 09:09:38 +0000
Message-ID: <77546.c573568110@nixpkgs.nixlore.dev>
In-Reply-To: <77546@nixpkgs.nixlore.dev>
References: <77546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77546#issuecomment-573568110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however, looking at the package:
```
    extras_require={
        'ssh':  ['paramiko'],
    },
```
generally optional dependencies are left to the user to add.
