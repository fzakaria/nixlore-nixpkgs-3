From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 55 - Remove inactive Nixpkgs committers
Date: Mon, 20 Jan 2025 20:30:16 +0000
Message-ID: <88867.c2603189587@nixpkgs.nixlore.dev>
In-Reply-To: <88867@nixpkgs.nixlore.dev>
References: <88867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88867#issuecomment-2603189587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow github thinks you are not doing any commits.

```
(Pdb) [c for c in nixpkgs.get_commits(author="lf-", since=datetime.datetime(2024, 1, 1, 0, 0))]
[]
```

Maybe your emails is not associated with the github account?

*EDIT* whatever this is. I don't care, just worked around it: https://github.com/nix-community/rfc55/commit/c58eab1f799c115e2ea7623f2f2a9d74b60506c1 not worth the effort for a script that I run once a year.
