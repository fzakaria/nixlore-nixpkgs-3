From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.svn_all_fast_export: init at 1.0.11
Date: Wed, 07 Feb 2018 23:40:45 +0000
Message-ID: <34684.c363950174@nixpkgs.nixlore.dev>
In-Reply-To: <34684@nixpkgs.nixlore.dev>
References: <34684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34684#issuecomment-363950174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34684&attempt_id=e16b608a-d2ab-408d-a120-dd54bdd5516a)

Partial log (click to expand)
```
rm -f -r /nix/store/2s97asbhdlih83ab3mairp1mx9749bil-svn-all-fast-export-1.0.11/usr/bin/svn-all-fast-export.app
/nix/store/va18i9srizmw1vgwafidnlqjjgf0wd3m-qtbase-5.10.0-dev/bin/qmake -install qinstall ../svn-all-fast-export.app /nix/store/2s97asbhdlih83ab3mairp1mx9749bil-svn-all-fast-export-1.0.11/usr/bin/svn-all-fast-export.app
strip /nix/store/2s97asbhdlih83ab3mairp1mx9749bil-svn-all-fast-export-1.0.11/usr/bin/svn-all-fast-export.app/Contents/MacOS/svn-all-fast-export
make[1]: Leaving directory '/private/tmp/nix-build-svn-all-fast-export-1.0.11.drv-0/source/src'
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2s97asbhdlih83ab3mairp1mx9749bil-svn-all-fast-export-1.0.11
postPatchMkspecs
postPatchMkspecs
/nix/store/2s97asbhdlih83ab3mairp1mx9749bil-svn-all-fast-export-1.0.11
```
