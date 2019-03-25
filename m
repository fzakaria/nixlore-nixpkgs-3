From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 4.20.0 -> 5.0.0
Date: Mon, 25 Mar 2019 12:13:49 +0000
Message-ID: <58136.r218291702@nixpkgs.nixlore.dev>
In-Reply-To: <58136@nixpkgs.nixlore.dev>
References: <58136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58136#pullrequestreview-218291702
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I could successfully test it on `nixos-unstable`.
There are no file additions or removals and the closure did not change significantly:
```
/nix/store/59bgffspk244mqirsv3j4x95qj7q150h-iproute2-4.20.0	   46638176
/nix/store/0jzhk6058p7jhf7pjjmdvjjbbxqqd3my-iproute2-5.0.0	   46661416
```

The changelog seems also fine: https://www.spinics.net/lists/netdev/msg558574.html

Reviewed-by: primeos <primeos@users.noreply.github.com>
