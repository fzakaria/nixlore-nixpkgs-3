From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.21.1 -> 0.22.0
Date: Sat, 09 Jun 2018 11:36:04 +0000
Message-ID: <41743.c395962309@nixpkgs.nixlore.dev>
In-Reply-To: <41743@nixpkgs.nixlore.dev>
References: <41743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41743#issuecomment-395962309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41743&attempt_id=7a359691-c004-4995-8eaf-d5511fb7515d)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qs5vnmw9d3pym4j0k8cqsxz9rq5dafhb-ruby2.4.4-solargraph-0.22.0
patching script interpreter paths in /nix/store/qs5vnmw9d3pym4j0k8cqsxz9rq5dafhb-ruby2.4.4-solargraph-0.22.0
/nix/store/qs5vnmw9d3pym4j0k8cqsxz9rq5dafhb-ruby2.4.4-solargraph-0.22.0/lib/ruby/gems/2.4.0/gems/solargraph-0.22.0/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/phl73kiv749hr5nd376vh7v9jd27gfxm-ruby-2.4.4/bin/ruby"
/nix/store/qs5vnmw9d3pym4j0k8cqsxz9rq5dafhb-ruby2.4.4-solargraph-0.22.0/lib/ruby/gems/2.4.0/gems/solargraph-0.22.0/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/phl73kiv749hr5nd376vh7v9jd27gfxm-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/qs5vnmw9d3pym4j0k8cqsxz9rq5dafhb-ruby2.4.4-solargraph-0.22.0...
building '/nix/store/97sx9lvg47rkg81l0jzhga6bfhsldcfh-solargraph-0.22.0.drv'...
created 83 symlinks in user environment
building '/nix/store/7cf9b9l4l6lh8y81n0489k3jpj46nk5z-solargraph-0.22.0.drv'...
/nix/store/vn5a10pzynw726napvgs6bh7gfffdc6f-solargraph-0.22.0
```
