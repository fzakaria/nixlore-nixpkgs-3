From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.4.0 -> 3.5.0
Date: Wed, 28 Nov 2018 20:16:56 +0000
Message-ID: <51117.c442589690@nixpkgs.nixlore.dev>
In-Reply-To: <51117@nixpkgs.nixlore.dev>
References: <51117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51117#issuecomment-442589690
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it could be simplified to
```nix
  src = fetchzip {
    url = "https://github.com/lm-sensors/lm-sensors/archive/V3-5-0.tar.gz"
    sha256 = "<somehash>";
  };
```
