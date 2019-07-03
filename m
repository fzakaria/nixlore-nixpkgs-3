From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: v1.14.2 -> v1.15.0
Date: Wed, 03 Jul 2019 20:30:38 +0000
Message-ID: <64247.r257720445@nixpkgs.nixlore.dev>
In-Reply-To: <64247@nixpkgs.nixlore.dev>
References: <64247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64247#pullrequestreview-257720445
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64247` passes on NixOS
diff LGTM
binary works

```
./results/cri-o/bin/crio --help
NAME:
   crio - crio server
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
