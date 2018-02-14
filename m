From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Wed, 14 Feb 2018 22:18:49 +0000
Message-ID: <34983.c365763756@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-365763756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=7dbf0915-4fca-47bc-bfd6-3af671f77b7c)

Partial log (click to expand)
```
XFAIL test_views.py::TestStatusInfoPlugin::()::test_no_master_update
  sometimes fail due to race condition in db table creation
XPASS test_keyfs.py::TestSubscriber::()::test_persistent test monkeypatching wrong thing after refactoring
XPASS test_streaming.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_nginx.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_replica.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_replica_nginx.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux

============== 757 passed, 3 xfailed, 5 xpassed in 501.23 seconds ==============
/nix/store/2knlddx6rajcfhhhbmlvwfdnbsp5514h-devpi-server-4.4.0
```
