From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: init at 0.21.1
Date: Sat, 26 May 2018 14:19:06 +0000
Message-ID: <41089.c392264483@nixpkgs.nixlore.dev>
In-Reply-To: <41089@nixpkgs.nixlore.dev>
References: <41089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41089#issuecomment-392264483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41089&attempt_id=1f77ec1f-9917-46d2-a38f-a90bae02baf1)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c67vqf3nrl12dalnngbzfms2chwd3vxk-ruby2.4.4-solargraph-0.21.1
patching script interpreter paths in /nix/store/c67vqf3nrl12dalnngbzfms2chwd3vxk-ruby2.4.4-solargraph-0.21.1
/nix/store/c67vqf3nrl12dalnngbzfms2chwd3vxk-ruby2.4.4-solargraph-0.21.1/lib/ruby/gems/2.4.0/gems/solargraph-0.21.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
/nix/store/c67vqf3nrl12dalnngbzfms2chwd3vxk-ruby2.4.4-solargraph-0.21.1/lib/ruby/gems/2.4.0/gems/solargraph-0.21.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/c67vqf3nrl12dalnngbzfms2chwd3vxk-ruby2.4.4-solargraph-0.21.1...
building '/nix/store/g0198v792bz1rgmafybdcmd5pzikiv15-solargraph-0.21.1.drv'...
created 79 symlinks in user environment
building '/nix/store/wv0dnlw8h6g3m0kzk5kj9nkknkc7rjhr-solargraph-0.21.1.drv'...
/nix/store/fxg23a0il0i5yi05in8rk3klfsng9qvj-solargraph-0.21.1
```
