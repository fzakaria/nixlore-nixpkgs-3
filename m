From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.32.1 -> 0.34.2
Date: Wed, 03 Jul 2019 20:28:46 +0000
Message-ID: <64246.r257719637@nixpkgs.nixlore.dev>
In-Reply-To: <64246@nixpkgs.nixlore.dev>
References: <64246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64246#pullrequestreview-257719637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64246` passes on NixOS
diff LGTM (although, I don't know much about packaing ruby packages)
binary works

```
[14 built, 13 copied (26.2 MiB), 13.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64246
1 package were build:
solargraph
```
```
./results/solargraph/bin/solargraph --help
Commands:
  solargraph --version, -v            # Print the version
  solargraph available-cores          # List available documentation versions
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
