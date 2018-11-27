From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundix: 2.3.1 -> 2.4.0
Date: Tue, 27 Nov 2018 23:59:22 +0000
Message-ID: <51146.c442265015@nixpkgs.nixlore.dev>
In-Reply-To: <51146@nixpkgs.nixlore.dev>
References: <51146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51146#issuecomment-442265015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51146&attempt_id=50f12854-6cfd-4943-a645-4832c1fe3522)

Attempted: bundix

Partial log (click to expand)
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/0jx4wxfw6b87gzjz9jcvim1skgkxg0rb-bundix-2.4.0/lib/ruby/gems/2.5.0/bin
  Gem home: /nix/store/0jx4wxfw6b87gzjz9jcvim1skgkxg0rb-bundix-2.4.0/lib/ruby/gems/2.5.0
Successfully installed bundix-2.4.0
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/0jx4wxfw6b87gzjz9jcvim1skgkxg0rb-bundix-2.4.0
/nix/store/0jx4wxfw6b87gzjz9jcvim1skgkxg0rb-bundix-2.4.0/lib/ruby/gems/2.5.0/gems/bundix-2.4.0/bin/bundix: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/l977nffsm9vikszj4znjlnhgg57gzdc1-ruby-2.5.3/bin/ruby"
/nix/store/0jx4wxfw6b87gzjz9jcvim1skgkxg0rb-bundix-2.4.0
```
