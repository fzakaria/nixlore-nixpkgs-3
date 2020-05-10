From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 5.0.8 -> 6.0.1
Date: Sun, 10 May 2020 16:45:03 +0000
Message-ID: <87472.c626355843@nixpkgs.nixlore.dev>
In-Reply-To: <87472@nixpkgs.nixlore.dev>
References: <87472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87472#issuecomment-626355843
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redis test is failing for ofborg, maybe related:
```
machine # [    9.208286] redis-server[746]: WARNING supervised by systemd - you MUST set appropriate values for TimeoutStartSec and TimeoutStopSec in your service unit.
```
