From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t: 2.9.0 -> 3.1.0
Date: Thu, 22 Mar 2018 21:23:55 +0000
Message-ID: <37659.c375462172@nixpkgs.nixlore.dev>
In-Reply-To: <37659@nixpkgs.nixlore.dev>
References: <37659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37659#issuecomment-375462172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37659&attempt_id=ba9eaf81-ec64-4f5c-9aa0-7234a9c59c1c)

Attempted: t

Partial log (click to expand)
```
Successfully installed t-3.1.0
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1wmi2hm6nbjva68b9gcm9wvy66g8niw-ruby2.4.3-t-3.1.0
patching script interpreter paths in /nix/store/d1wmi2hm6nbjva68b9gcm9wvy66g8niw-ruby2.4.3-t-3.1.0
/nix/store/d1wmi2hm6nbjva68b9gcm9wvy66g8niw-ruby2.4.3-t-3.1.0/lib/ruby/gems/2.4.0/gems/t-3.1.0/bin/t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hxjkqigagdz52vv64yyf8695q5bgrb2d-ruby-2.4.3/bin/ruby"
checking for references to /tmp/nix-build-ruby2.4.3-t-3.1.0.drv-0 in /nix/store/d1wmi2hm6nbjva68b9gcm9wvy66g8niw-ruby2.4.3-t-3.1.0...
building path(s) ‘/nix/store/ddqbxwydczyfyhwpn4q5xbkwla33dalk-t-3.1.0’
created 83 symlinks in user environment
/nix/store/ddqbxwydczyfyhwpn4q5xbkwla33dalk-t-3.1.0
```
