From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Fri, 09 Nov 2018 21:29:17 +0000
Message-ID: <50045.r173598113@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#pullrequestreview-173598113
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not prevent the use of the tool but:
```shell
$ ./result/bin/lynis show version
/nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0/bin/.lynis-wrapped: line 593: [: argument expected
2.7.0
```

Don't merge yet I'll try and hotfix this.
