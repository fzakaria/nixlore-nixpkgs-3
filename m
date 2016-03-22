From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init at 2.0.1
Date: Tue, 22 Mar 2016 20:14:20 +0000
Message-ID: <14124.c200001162@nixpkgs.nixlore.dev>
In-Reply-To: <14124@nixpkgs.nixlore.dev>
References: <14124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14124#issuecomment-200001162
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unrelated, but I tried building and got:

```
curl: (22) The requested URL returned error: 503 Service Unavailable
/nix/store/wfh61l85g730j6l1qg58i9bfmsy5jdlh-xz-5.2.2/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/1l0vpnwg7bjwbj7ghgd0v52w2d5bfagdjrdbh101dfyzvbmkdyyq.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/y5j91bndalrgf7idifrzcqw24pjd45f5-spidermonkey-17.0.0’ from any binary cache
fetching path ‘/nix/store/y5j91bndalrgf7idifrzcqw24pjd45f5-spidermonkey-17.0.0’ failed with exit code 1
killing process 12590
killing process 12589
error: some substitutes for the outputs of derivation ‘/nix/store/cf01mahy0a10xjzkj2b7ix9p71cif24f-gconf-2.32.4.drv’ failed (usually happens due to networking issues); try ‘--fallback’ to build derivation from source 
```
