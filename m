From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 2.2.2 -> 2.3.0
Date: Fri, 18 Oct 2019 08:26:37 +0000
Message-ID: <71241.r303734586@nixpkgs.nixlore.dev>
In-Reply-To: <71241@nixpkgs.nixlore.dev>
References: <71241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71241#pullrequestreview-303734586
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 71241` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- oxipng

---
```shell
$ ./results/oxipng/bin/oxipng -o 4 -i 1 --strip safe ~/Downloads/Sample-png-image-5mb.png 
Processing: /home/demo/Downloads/Sample-png-image-5mb.png
    1800x1350 pixels, PNG format
    3x8 bits/pixel, RGB
    IDAT size = 5246721 bytes
    File size = 5249494 bytes
Trying: 24 combinations
    IDAT size = 5246721 bytes (0 bytes decrease)
    file size = 5246856 bytes (2638 bytes = 0.05% decrease)
Output: /home/demo/Downloads/Sample-png-image-5mb.png
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
