From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Fri, 25 Oct 2019 22:13:49 +0000
Message-ID: <65698.c546530199@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-546530199
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe, the error on aarch64 is deceivingly related-looking:
```
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```

But really that only seems to occur as a result of heavy aarch64 builder usage, nothing with this PR.
