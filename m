From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: add .desktop file and use high-res app icon
Date: Thu, 25 Apr 2019 08:32:52 +0000
Message-ID: <59915.c486572423@nixpkgs.nixlore.dev>
In-Reply-To: <59915@nixpkgs.nixlore.dev>
References: <59915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59915#issuecomment-486572423
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash mismatch
```
 wanted: sha256:09ip3ppb81szn85l32zh3xiyp9kblcz8d0ngw83ilyr7p796m402
  got:    sha256:1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0
```

Note that `fetchpatch` normalizes the generated patch, so if you for example retrieved the hash from
`nix-prefetch-url` it won't be correct.
