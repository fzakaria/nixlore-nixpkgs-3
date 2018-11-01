From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.3 -> 3.6.1
Date: Thu, 01 Nov 2018 06:30:39 +0000
Message-ID: <49460.c434945044@nixpkgs.nixlore.dev>
In-Reply-To: <49460@nixpkgs.nixlore.dev>
References: <49460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49460#issuecomment-434945044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49460&attempt_id=f235dcc8-6356-4d2c-b4ae-3febb47a95ec)

Attempted: platformio

Partial log (click to expand)
```
tests/commands/test_settings.py::test_settings_check PASSED              [100%]

============= 10 passed, 1 skipped, 27 deselected in 0.87 seconds ==============
pytestcachePhase
building '/nix/store/m1ppcrcm7iciih03ar8ymha36xqjrzqw-platformio-usr-multi.drv'...
created 936 symlinks in user environment
building '/nix/store/rd9yx6g26qyzp6b6m8h9cizs8fzdmgss-platformio-fhs.drv'...
building '/nix/store/pbq1rxns6jmjsm14f8kjx1j5mvybf3z6-platformio-init.drv'...
building '/nix/store/m90y2z0861rr6i9h0sngn1fdbxi61hjj-platformio.drv'...
/nix/store/9npan03nlab77nvbxjrr2qk2nmrxp0vc-platformio
```
