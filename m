From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 11:09:08 +0000
Message-ID: <34983.c365895864@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-365895864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=2332e801-dec1-4244-af60-eb1f7fd47b24)

Partial log (click to expand)
```
  sometimes fail due to race condition in db table creation
XPASS test_keyfs.py::TestSubscriber::()::test_persistent test monkeypatching wrong thing after refactoring
XPASS test_streaming.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_nginx.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_replica.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_streaming_replica_nginx.py::test_streaming_differing_content_size[2-1.2] nginx 1.4 on linux
XPASS test_views.py::TestStatusInfoPlugin::()::test_no_issue_replica sometimes fail due to race condition in db table creation

============== 757 passed, 2 xfailed, 6 xpassed in 204.29 seconds ==============
/nix/store/jz3dakrfg7v9dcmk4s01n6jry48q1n4h-devpi-server-4.4.0
```
