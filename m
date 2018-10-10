From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.91.0 -> 2.105.2
Date: Wed, 10 Oct 2018 20:34:56 +0000
Message-ID: <48085.c428721450@nixpkgs.nixlore.dev>
In-Reply-To: <48085@nixpkgs.nixlore.dev>
References: <48085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48085#issuecomment-428721450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48085&attempt_id=0a83ba96-06fa-4a6d-ac59-e0fcde98ff20)

Attempted: fastlane

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2
/nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/sigh/lib/assets/resign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/gym/lib/assets/wrap_xcodebuild/xcbuild-safe.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/fastlane/lib/assets/completions/completion.bash: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/fastlane: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
/nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/bin-proxy: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/6n65na5df0pwknhnh9lq45sj76frmpfr-ruby2.5.1-fastlane-2.105.2...
building '/nix/store/ica3vq4q7vc2h25nq7z19d98ddy0pp69-fastlane-2.105.2.drv'...
created 198 symlinks in user environment
/nix/store/x4ap4qmfxvxdl2x2m01xlk5rkwp4lbm9-fastlane-2.105.2
```
