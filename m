From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Sun, 27 Dec 2026 17:33:10 +0000
Message-ID: <608140.c8126317901@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8126317901
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227173310.V7RxonWC7t9ErsMuJisqzZ-MRWhfSMW8_vYk463kzao@z>

Hmm, 824eafb038561ad6cbf46e2b306385ee50faf0d4 is the most recent change to the package and builds fine.

```console
$ nix build github:nixos/nixpkgs/824eafb038561ad6cbf46e2b306385ee50faf0d4#taskwarrior3
$ ./result/bin/task --version
3.6.0
```
