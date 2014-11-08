From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: fix, update, add console version
Date: Sat, 08 Nov 2014 21:04:46 +0000
Message-ID: <4822.c62278759@nixpkgs.nixlore.dev>
In-Reply-To: <4822@nixpkgs.nixlore.dev>
References: <4822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4822#issuecomment-62278759
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick grep has shown this:

```
development/libraries/pangomm/default.nix:    license     = with licenses; [ lgpl2 lgpl21 ];
```

So we can just do the same thing, I suppose. AFAIR it's unfortunately the second option (different files under different licenses).
