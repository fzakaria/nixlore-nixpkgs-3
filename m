From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Fix dependencies on Darwin
Date: Thu, 23 Aug 2018 09:15:32 +0000
Message-ID: <45495.c415348797@nixpkgs.nixlore.dev>
In-Reply-To: <45495@nixpkgs.nixlore.dev>
References: <45495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45495#issuecomment-415348797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45495&attempt_id=60ab20b9-6adf-4724-841b-6d7ac2bf2896)

Attempted: pass

Partial log (click to expand)
```
# passed all 14 test(s)
1..14
ok 1 - Make sure grep prints normal lines
ok 2 - Test passing the "-i" option to grep
# passed all 2 test(s)
1..2
ok 1 - Make sure find resolves correct files
# passed all 1 test(s)
1..1
/nix/store/b6yx7b23rmczk45ymwh5bfnv7ikp9hvf-password-store-1.7.3
```
