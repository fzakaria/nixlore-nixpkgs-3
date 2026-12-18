From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Fri, 18 Dec 2026 05:54:49 +0000
Message-ID: <584562.c7831729489@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7831729489
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218055449.LRee_xU1rn87qcbK86TqL2aLs07e0eKADekZNZZctGQ@z>

Built Ladybird from this PR, can confirm webGL works and gpu_painting is enabled
Easy ```nix run``` for anyone who came across this PR wanting to test out the alpha (you'll still have to compile it):
```
nix run github:NixOS/nixpkgs/pull/584562/head#ladybird
```
