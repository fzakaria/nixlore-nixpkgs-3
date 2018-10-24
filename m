From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 24 Oct 2018 14:07:16 +0000
Message-ID: <43133.c432672235@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-432672235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=8f9b6cc3-c2b8-4fc3-a8a4-36fa23dcb662)

Attempted: gsignond, gsignondPlugins.sasl, gsignondPlugins.oauth, gsignondPlugins.lastfm, gsignondPlugins.mail, libsignon-glib

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yykwkg85504ph12l7y5qvvy2z5c1xqsj-gsignond-plugin-oauth-2018-10-15/lib
patching script interpreter paths in /nix/store/yykwkg85504ph12l7y5qvvy2z5c1xqsj-gsignond-plugin-oauth-2018-10-15
checking for references to /build in /nix/store/yykwkg85504ph12l7y5qvvy2z5c1xqsj-gsignond-plugin-oauth-2018-10-15...
/nix/store/ss1afjzkqi8m32j61hk6kfsvwpi243ji-gsignond-2018-10-04
/nix/store/iwqnhgyy2pzx2fvm6xvsrrp5d67rdlaj-gsignond-plugin-sasl-2018-10-15
/nix/store/yykwkg85504ph12l7y5qvvy2z5c1xqsj-gsignond-plugin-oauth-2018-10-15
/nix/store/m7jv5d4slx6gcpg2zzqavhiipbij51qa-gsignond-plugin-lastfm-2018-05-07
/nix/store/x4vnra1blj52f0jipg1iycn8glfkhfzl-gsignond-plugin-mail-2018-10-04
/nix/store/sdashpzi5cv1vyk89lq0n4skq1rb4pns-libsignon-glib-2018-10-24
```
