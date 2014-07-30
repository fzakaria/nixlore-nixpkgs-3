From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add version 1.16
Date: Wed, 30 Jul 2014 14:15:42 +0000
Message-ID: <3401.c50619977@nixpkgs.nixlore.dev>
In-Reply-To: <3401@nixpkgs.nixlore.dev>
References: <3401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3401#issuecomment-50619977
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this gives me:
```
$ ./result/bin/urlwatch 
Traceback (most recent call last):
  File "/nix/store/j1ssdd5ryjyll76y2nzxpx9sslgxfpay-urlwatch-1.16/bin/.urlwatch-wrapped", line 159, in <module>
    parser = optparse.OptionParser(usage='%%prog [options]\n\n%s' % __doc__.strip(), version=pkgname+' '+__version__)
AttributeError: 'NoneType' object has no attribute 'strip'
```
