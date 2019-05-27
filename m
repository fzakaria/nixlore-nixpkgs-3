From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.10.2 -> 4.10.4
Date: Mon, 27 May 2019 11:28:39 +0000
Message-ID: <61993.c496180399@nixpkgs.nixlore.dev>
In-Reply-To: <61993@nixpkgs.nixlore.dev>
References: <61993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61993#issuecomment-496180399
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build fails with (since https://hydra.nixos.org/build/92268166):
```
[43/52] Compiling source3/modules/nfs41acl.x
/bin/sh: rpcgen: command not found
```
