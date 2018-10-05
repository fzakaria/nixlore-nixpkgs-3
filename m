From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.28.1 -> 0.28.2
Date: Fri, 05 Oct 2018 23:24:00 +0000
Message-ID: <47944.c427523959@nixpkgs.nixlore.dev>
In-Reply-To: <47944@nixpkgs.nixlore.dev>
References: <47944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47944#issuecomment-427523959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47944&attempt_id=3baebb20-c936-48ed-9ae4-59332dcddafb)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2v3k5v8w2grdx6ik4l4sxw998mwsg4pj-ruby2.5.1-solargraph-0.28.2
patching script interpreter paths in /nix/store/2v3k5v8w2grdx6ik4l4sxw998mwsg4pj-ruby2.5.1-solargraph-0.28.2
/nix/store/2v3k5v8w2grdx6ik4l4sxw998mwsg4pj-ruby2.5.1-solargraph-0.28.2/lib/ruby/gems/2.5.0/gems/solargraph-0.28.2/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
/nix/store/2v3k5v8w2grdx6ik4l4sxw998mwsg4pj-ruby2.5.1-solargraph-0.28.2/lib/ruby/gems/2.5.0/gems/solargraph-0.28.2/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/2v3k5v8w2grdx6ik4l4sxw998mwsg4pj-ruby2.5.1-solargraph-0.28.2...
building '/nix/store/q93xms8rdp7xkzzvys0fj131fgyn8160-solargraph-0.28.2.drv'...
created 83 symlinks in user environment
building '/nix/store/yz8hmak7rhfzg2b4j9fjhnp90x0wp17f-solargraph-0.28.2.drv'...
/nix/store/sdgccz6dnfxg3c62dnlq63a35rpsphvx-solargraph-0.28.2
```
