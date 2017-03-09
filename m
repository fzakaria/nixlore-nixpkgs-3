From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fake Xcode derivation
Date: Thu, 09 Mar 2017 11:52:21 +0000
Message-ID: <12604.c285331634@nixpkgs.nixlore.dev>
In-Reply-To: <12604@nixpkgs.nixlore.dev>
References: <12604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12604#issuecomment-285331634
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to merge this, following packages should be migrated to use `nix-code` as a dependency too:
Applications/audio/chuck/default.nix                                                                                                                                                                                                                                             

- [ ] [MacVim](/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vim/macvim.nix#L33)                                                                                                                                                                                                                                          
- [ ] [QT 5.6](/NixOS/nixpkgs/tree/master/pkgs/development/libraries/qt-5/5.6/qtbase/default.nix#L80)                                                                                                                                                                                                                             
- [ ] [QT 5.7](/NixOS/nixpkgs/tree/master/pkgs/development/libraries/qt-5/5.7/qtbase/default.nix), currently in PR #23602                                                                                                                                                                                                                               
- [ ] [V8](/NixOS/nixpkgs/tree/master/pkgs/development/libraries/v8/3.16.14.nix#L27)                                                                                                                                                                                                                                             
- [ ] [Xcodewrapper?](/NixOS/nixpkgs/tree/master/pkgs/development/mobile/xcodeenv/xcodewrapper.nix#L8)                                                                                                                                                                                                                                    
- [ ] [Node Packages](/NixOS/nixpkgs/tree/master/pkgs/development/node-packages/default-v6.nix#L52)                                                                                                                                                                                                                                      
- [ ] [PhantomJS2](/NixOS/nixpkgs/tree/master/pkgs/development/tools/phantomjs2/default.nix#L66)                                                                                                                                                                                                                                     
- [ ] [Pinentry-mac](/NixOS/nixpkgs/tree/master/pkgs/tools/security/pinentry-mac/default.nix#L12)
