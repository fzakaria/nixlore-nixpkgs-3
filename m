From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin: fix build
Date: Sat, 07 Apr 2018 10:22:58 +0000
Message-ID: <38542.c379459272@nixpkgs.nixlore.dev>
In-Reply-To: <38542@nixpkgs.nixlore.dev>
References: <38542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38542#issuecomment-379459272
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ wget http://spinroot.com/spin/Src/spin648.tar.gz
--2018-04-07 18:20:11--  http://spinroot.com/spin/Src/spin648.tar.gz
Resolving spinroot.com (spinroot.com)... 104.28.11.21, 104.28.10.21, 2400:cb00:2048:1::681c:b15, ...
Connecting to spinroot.com (spinroot.com)|104.28.11.21|:80... connected.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [application/x-gzip]
Saving to: ‘spin648.tar.gz’

spin648.tar.gz                                           [      <=>                                                                                                             ] 531.86K   422KB/s    in 1.3s    

2018-04-07 18:20:13 (422 KB/s) - ‘spin648.tar.gz’ saved [544622]


$ sha256sum spin648.tar.gz 
0035bb114157a759e047c7f94ede0a3d7149003893914c9bbdff45e074ab6ae7  spin648.tar.gz
```
Do you have the same sha256sum ?
