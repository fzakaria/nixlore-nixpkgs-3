From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: add .desktop file and use high-res app icon
Date: Thu, 25 Apr 2019 09:15:50 +0000
Message-ID: <59915.c486587267@nixpkgs.nixlore.dev>
In-Reply-To: <59915@nixpkgs.nixlore.dev>
References: <59915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59915#issuecomment-486587267
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that `fetchpatch` normalizes the generated patch, so if you for example retrieved the hash from
> `nix-prefetch-url` it won't be correct.

I did use `nix-prefetch-url` to retrieve the hash.

The build succeeds for me with either `09ip3ppb81szn85l32zh3xiyp9kblcz8d0ngw83ilyr7p796m402` or `1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0` set in `fetchpatch`. Not sure what's going on there. Other values do fail for me with a hash mismatch.

I guess I should use `1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0`? Not sure why you're getting different results (or why both hashes work for me).
