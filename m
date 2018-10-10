From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.91.0 -> 2.105.2
Date: Wed, 10 Oct 2018 20:36:02 +0000
Message-ID: <48085.c428721850@nixpkgs.nixlore.dev>
In-Reply-To: <48085@nixpkgs.nixlore.dev>
References: <48085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48085#issuecomment-428721850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48085&attempt_id=b078ccbf-181b-4013-b21c-dc5d44273ae1)

Attempted: fastlane

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2
/nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/sigh/lib/assets/resign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/bin-proxy: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
/nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/bin/fastlane: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
/nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/gym/lib/assets/wrap_xcodebuild/xcbuild-safe.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2/lib/ruby/gems/2.5.0/gems/fastlane-2.105.2/fastlane/lib/assets/completions/completion.bash: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3isnmjhhhanq25iid0v1c26w33bxvyxm-ruby2.5.1-fastlane-2.105.2...
building '/nix/store/b7zvyfx9m9q6xwcr9xvifmzvp2c72v0j-fastlane-2.105.2.drv'...
created 198 symlinks in user environment
/nix/store/485y3ihwa1rb844w3ijd197srmqwh0ix-fastlane-2.105.2
```
