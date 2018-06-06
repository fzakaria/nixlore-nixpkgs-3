From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.0 -> 3.1.1
Date: Wed, 06 Jun 2018 09:49:08 +0000
Message-ID: <41553.c395012013@nixpkgs.nixlore.dev>
In-Reply-To: <41553@nixpkgs.nixlore.dev>
References: <41553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41553#issuecomment-395012013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41553&attempt_id=b583eb0d-325c-450a-9b44-74ccb7c943c1)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmi_info: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmi_port: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmiutil_evt: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/evt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1...
moving /nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/sbin/* to /nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1/bin
/nix/store/44j9h5nv3vidn4yja2bkn7599gdx12i9-ipmiutil-3.1.1
```
