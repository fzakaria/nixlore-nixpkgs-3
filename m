From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 12:56:35 +0000
Message-ID: <38738.c381126692@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381126692
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased again with #38899 being merged

nox:

```
=== Reviewing PR 38738 : i3pystatus: 3.35 -> unstable
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /tmp/nox-review-n4hxx323: python27Packages.goobook python36Packages.bugwarrior python27Packages.keyring python27Packages.bugwarrior urlwatch gnome15 python27Packages.praw python36Packages.praw python27Packages.ofxclient i3pystatus jrnl python27Packages.prawcore bonfire backintime-common python36Packages.keyring python36Packages.sopel python36Packages.prawcore python36Packages.ofxclient
Invoking nix-build -A python27Packages.goobook -A python36Packages.bugwarrior -A python27Packages.keyring -A python27Packages.bugwarrior -A urlwatch -A gnome15 -A python27Packages.praw -A python36Packages.praw -A python27Packages.ofxclient -A i3pystatus -A jrnl -A python27Packages.prawcore -A bonfire -A backintime-common -A python36Packages.keyring -A python36Packages.sopel -A python36Packages.prawcore -A python36Packages.ofxclient /home/anon/.nox/nixpkgs
/nix/store/mxdskcmzjz8dd72b2bxhszswqiqyh5xq-python2.7-goobook-1.9
/nix/store/3kgl6dd1wsfpr7jld8b63i93nqarlf6f-python3.6-bugwarrior-1.5.1
/nix/store/w921a4jzcc34zgz4vpcc37q0dway7c11-python2.7-keyring-12.0.1
/nix/store/mwhadc4h6cmng7cfs438c0cpr4id1drk-python2.7-bugwarrior-1.5.1
/nix/store/67i6p9cqllpikw65vfq3qjhv7vwjh06l-urlwatch-2.9
/nix/store/jfar20scg13z54n16119380y2v0p0km2-gnome15-2016-06-10
/nix/store/90qh8j720y83aygixglannwy07bi5zr5-python2.7-praw-5.4.0
/nix/store/6v66a5yapic1rj8xa483mxv9m91mf9bs-python3.6-praw-5.4.0
/nix/store/j36ill4gkwmmnb4x4m0hh6x2nkxx6z77-python2.7-ofxclient-2.0.3
/nix/store/8wgq0f4f3rs8n338bl99l324pqjyjvkd-i3pystatus-2018-04-11-unstable
/nix/store/5xdzjaxjgcp6b5c6k472jazc2832rh3b-jrnl-1.9.8
/nix/store/v76sfpn4ipkja032q0jgrxpiklzsg7f4-python2.7-prawcore-0.14.0
/nix/store/q93az5pkfyp79h319gr9dhc3jn5fr6m6-bonfire-unstable-2017-01-19
/nix/store/sz940rv778zxmizibm36qbi9nf0slqmz-backintime-common-1.1.24
/nix/store/v5jaq1d3rfmvg2qv9bzmrhmb12r0h18j-python3.6-keyring-12.0.1
/nix/store/14h6p8c90kf1sgkhawznasih807br9d6-python3.6-sopel-6.3.1
/nix/store/sgqdap42b49sqw4ll50i9sq2gwyzxwar-python3.6-prawcore-0.14.0
/nix/store/8s2aw58flgncnsy33c9rn7zkjr0gkb9c-python3.6-ofxclient-2.0.3
Result in /tmp/nox-review-n4hxx323
total 0
```
