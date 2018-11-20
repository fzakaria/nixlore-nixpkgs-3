From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: 2.7.1 -> 2.7.2
Date: Tue, 20 Nov 2018 01:35:07 +0000
Message-ID: <50812.c440104460@nixpkgs.nixlore.dev>
In-Reply-To: <50812@nixpkgs.nixlore.dev>
References: <50812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50812#issuecomment-440104460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50812&attempt_id=c2158192-a298-4c9b-8840-cc7b9483ada7)

Attempted: ansible

Partial log (click to expand)
```
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-playbook-wrapped'...
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-connection-wrapped'...
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-wrapped'...
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-console-wrapped'...
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-doc-wrapped'...
wrapping `/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/bin/.ansible-pull-wrapped'...
cannot link '/nix/store/.links/0sjyp6sza4ji3k4bf92f6p4m2sx5r53lmvk8mcmx7vl976b8rwl7' to '/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/lib/python2.7/site-packages/ansible/modules/cloud/google/gcdns_record.pyc': No space left on device
cannot link '/nix/store/.links/18swxapizxr5k9l6vswm2wbmbglvf6lmsqs62140sdgm6np528sb' to '/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/lib/python2.7/site-packages/ansible/modules/cloud/rackspace/rax_cdb.pyc': No space left on device
cannot link '/nix/store/.links/1q8061554yplmcm4jl48g20b8kxizz4map7a27hfc108hrggdfa1' to '/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2/lib/python2.7/site-packages/ansible/modules/network/avi/avi_customipamdnsprofile.pyc': No space left on device
/nix/store/6b36g37nnvxklm947834fib485sdfajc-python2.7-ansible-2.7.2
```
