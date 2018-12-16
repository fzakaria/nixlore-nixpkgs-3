From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.32.0 -> 0.33.0
Date: Sun, 16 Dec 2018 11:32:01 +0000
Message-ID: <52279.c447635876@nixpkgs.nixlore.dev>
In-Reply-To: <52279@nixpkgs.nixlore.dev>
References: <52279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52279#issuecomment-447635876
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gparted fails with:
```
======================
libparted : 3.2
======================
/nix/store/h6yr54ggrimb6zbbkwgbql27bvfa44md-gparted-0.33.0/bin/.gparted-wrapped: line 202: 17108 Segmentation fault      $BASE_CMD
--runtime cannot be used with unmask
```
