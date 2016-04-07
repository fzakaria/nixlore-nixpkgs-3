From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 07 Apr 2016 14:52:53 +0000
Message-ID: <7701.c206940052@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-206940052
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nixpkgs git:(closure-size) ✗ nix-build -A hello              
/nix/store/1l1gixy980jp1x2nmsh5aww5vmxy095p-hello-2.10
 nixpkgs git:(closure-size) ✗ result/bin/hello
Hello, world!
 nixpkgs git:(closure-size) ✗ nix-build -A pkgsi686Linux.hello
/nix/store/cfkd9qczz962hcl5r3pqz4q9n61r1h4g-hello-2.10
 nixpkgs git:(closure-size) ✗ result/bin/hello
Hello, world!
 nixpkgs git:(closure-size) ✗ 
```
