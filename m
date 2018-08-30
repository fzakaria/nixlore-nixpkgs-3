From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: 1.5.6.2 -> 1.5.7.1
Date: Thu, 30 Aug 2018 13:57:26 +0000
Message-ID: <45780.c417328808@nixpkgs.nixlore.dev>
In-Reply-To: <45780@nixpkgs.nixlore.dev>
References: <45780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45780#issuecomment-417328808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45780&attempt_id=ef7f7579-a047-46ad-94c9-4158426fc633)

Attempted: asciidoctor

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zccyl14px2z1331qy96agc9dvgv73p6l-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16
patching script interpreter paths in /nix/store/zccyl14px2z1331qy96agc9dvgv73p6l-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16
/nix/store/zccyl14px2z1331qy96agc9dvgv73p6l-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16/lib/ruby/gems/2.4.0/gems/asciidoctor-pdf-1.5.0.alpha.16/bin/asciidoctor-pdf: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xkzj19d9rlapr9d6kf8igw8303qp2wfp-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/zccyl14px2z1331qy96agc9dvgv73p6l-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16...
building '/nix/store/0r3v7lxf7rxg1afafjz27vb6lyy4kp4j-asciidoctor-1.5.7.1.drv'...
created 149 symlinks in user environment
building '/nix/store/n0lml9qmihfrkzrcjmmp5jz0nn8knccq-asciidoctor-1.5.7.1.drv'...
/nix/store/igvam9ip5py65jdndqhmq8ay6242k8hr-asciidoctor-1.5.7.1
```
