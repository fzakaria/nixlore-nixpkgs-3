From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peru: 1.1.0 -> 1.1.3
Date: Wed, 28 Feb 2018 02:58:26 +0000
Message-ID: <35957.c369104968@nixpkgs.nixlore.dev>
In-Reply-To: <35957@nixpkgs.nixlore.dev>
References: <35957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35957#issuecomment-369104968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35957&attempt_id=79210bdb-ae30-454a-842d-1ef53c1ffc59)

Partial log (click to expand)
```
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/hg/hg_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/noop_cache/noop_cache_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/empty/empty_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/print/print_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/rsync/rsync_plugin.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/curl/curl_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/svn/svn_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-peru-1.1.3.drv-0 in /nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3...
wrapping `/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3/bin/peru'...
/nix/store/am3inbmcx4clhav76xvryzy9bs2laiwb-peru-1.1.3
```
