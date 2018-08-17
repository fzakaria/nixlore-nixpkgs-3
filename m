From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Fri, 17 Aug 2018 07:27:44 +0000
Message-ID: <41848.c413781759@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-413781759
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill 1.19.2 just came out I see an update.nix.
Not sure how it's supposed to be run but here are some info:
```
Following https://www.mendeley.com/repositories/ubuntu/stable/amd64/mendeleydesktop-latest -> https://www.mendeley.com/autoupdates/ubuntu/latest/amd64 ...
Following https://www.mendeley.com/autoupdates/ubuntu/latest/amd64 -> https://desktop-download.mendeley.com/download/apt/pool/main/m/mendeleydesktop/mendeleydesktop_1.19.2-stable_amd64.deb ...
Following https://www.mendeley.com/repositories/ubuntu/stable/i386/mendeleydesktop-latest -> https://www.mendeley.com/autoupdates/ubuntu/latest/i386 ...
Following https://www.mendeley.com/autoupdates/ubuntu/latest/i386 -> https://desktop-download.mendeley.com/download/apt/pool/main/m/mendeleydesktop/mendeleydesktop_1.19.2-stable_i386.deb ...
amd64 version: 1.19.2
i386 version:  1.19.2
error: getting status of '/home/teto/default.nix': No such file or directory
error: getting status of '/home/teto/default.nix': No such file or directory
Prefetching amd64...
path is '/nix/store/fdl5pda368hz9p96nb9vvif5ba9i8vdr-mendeleydesktop_1.19.2-stable_amd64.deb'
Prefetching i386...
path is '/nix/store/jjkfjq4c1ldd4y7f4617qhfqqnvz2cgy-mendeleydesktop_1.19.2-stable_i386.deb'


Time to update to 1.19.2 !

32bit (i386):
  Old: 
  New: 11zh9dckj3krbj64ap1am6phhjj18595d1i8gdq81z13arxhg1m5
64bit (amd64):
  Old: 
  New: 07apz68sc4k2nl3cvhxrj9rdfra2klnjx64k2ppayvggl4nb6lzh

```
