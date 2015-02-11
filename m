From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot compile ceph-0.92
Date: Wed, 11 Feb 2015 21:11:31 +0000
Message-ID: <6308.c73965652@nixpkgs.nixlore.dev>
In-Reply-To: <6308@nixpkgs.nixlore.dev>
References: <6308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6308#issuecomment-73965652
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You ran out of space in /tmp.
On Feb 11, 2015 12:51 PM, "letac" notifications@github.com wrote:

> cannot compile ceph-0.92
> 
> building librbd_replay.la
> CXXLD librbd_replay.la
> libtool: link: warning: /nix/store/blyb4nanz9qdwgjqd0x49ghw15lnhd7v-gcc-4.8.4/lib/gcc/x86_64-unknown-linux-gnu/4.8.4/../../../../lib64/libstdc++.la'
> seems to be moved
> libtool: link: warning:/nix/store/blyb4nanz9qdwgjqd0x49ghw15lnhd7v-gcc-4.8.4/lib/gcc/x86_64-unknown-linux-gnu/4.8.4/../../../../lib64/libstdc++.la'
> seems to be moved
> libtool: link: warning: /nix/store/blyb4nanz9qdwgjqd0x49ghw15lnhd7v-gcc-4.8.4/lib/gcc/x86_64-unknown-linux-gnu/4.8.4/../../../../lib64/libstdc++.la'
> seems to be moved
> copying selected object files to avoid basename conflicts...
> ar:u' modifier ignored since D' is the default (seeU')
> ranlib: .libs/librbd_replay.a: No space left on device
> make[3]: **\* [librbd_replay.la] Error 1
> make[3]: Leaving directory /tmp/nix-build-ceph-0.92.drv-0/ceph/src'
> make[2]: **\* [all-recursive] Error 1
> make[2]: Leaving directory/tmp/nix-build-ceph-0.92.drv-0/ceph/src'
> make[1]: **\* [all] Error 2
> make[1]: Leaving directory /tmp/nix-build-ceph-0.92.drv-0/ceph/src'
> make: **\* [all-recursive] Error 1
> builder for/nix/store/fh8iwak3pw6fkflaclsj4yyw189n6gnx-ceph-0.92.drv'
> failed with exit code 2
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6308.
