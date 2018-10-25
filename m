From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tikzit: init at 2.0
Date: Thu, 25 Oct 2018 08:18:16 +0000
Message-ID: <48479.r168255111@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479#pullrequestreview-168255111
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also consider:

* adding `enableParallelBuilding = true;` after checking it doesn't break the build

* there seems to be unit tests available (not sure) :
```nix
  doCheck = true;
  checkTarget = "test";
```
