From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: init at 0.14.2
Date: Sat, 20 May 2017 09:10:44 +0000
Message-ID: <25760.c302861273@nixpkgs.nixlore.dev>
In-Reply-To: <25760@nixpkgs.nixlore.dev>
References: <25760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25760#issuecomment-302861273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks also filesystem related.
```

FAIL: 105_require_path_on_device
================================

1c1
< fwup: correct
---
> fwup: catchall

Test failed!

Leaving test work files in '/build/fwup-v0.14.2-src/tests/work-105_require_path_on_device.test'
FAIL 105_require_path_on_device.test (exit status: 1)
```
