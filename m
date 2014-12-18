From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attic: fix path to OPENSSL headers.
Date: Thu, 18 Dec 2014 07:35:42 +0000
Message-ID: <5374.c67450616@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374#issuecomment-67450616
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wscott: Uhm... does it run for you?
```
$ ./result/bin/attic 
Traceback (most recent call last):
  File "/nix/store/rch5i4a7yk2dkyddp2a2qksc1amfhwm7-attic-0.14/bin/.attic-wrapped", line 3, in <module>
    from attic.archiver import main
  File "/nix/store/rch5i4a7yk2dkyddp2a2qksc1amfhwm7-attic-0.14/lib/python3.4/site-packages/attic/archiver.py", line 13, in <module>
    from attic.archive import Archive, ArchiveChecker
  File "/nix/store/rch5i4a7yk2dkyddp2a2qksc1amfhwm7-attic-0.14/lib/python3.4/site-packages/attic/archive.py", line 7, in <module>
    from attic.key import key_factory
  File "/nix/store/rch5i4a7yk2dkyddp2a2qksc1amfhwm7-attic-0.14/lib/python3.4/site-packages/attic/key.py", line 4, in <module>
    import msgpack
ImportError: No module named 'msgpack'
```
