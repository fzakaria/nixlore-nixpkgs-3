From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 00:37:13 +0000
Message-ID: <45432.c414866891@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414866891
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, tried building a collection of papers and slides and ran into this:

```
fixed-output derivation produced path '/nix/store/jjmbfglqfz0xlz96dphvi3as4k7i6dfb-ESIEEcv.tar.xz' with sha512 hash '11b0d4anf4r3xawpdcw89v2xf6b91qkmra9z4nhv26p49ra9pqwgnmviksz92dwhyhg6sd9slcsqq2h1hapk51z5548apj9lyf8grvs' instead of the expected hash '0qlm8xnxxpmr3lbbw0jxqsxs5k8n057d10vx2zj0rm8gw43vg0r2np8rm4ah2wx979v52jip4kp4pi6qjglfdrpq88psclirb1dlxkl'
fixed-output derivation produced path '/nix/store/vrch5hq89igspipan0hmf8vgb7ca3zmf-a5comb.tar.xz' with sha512 hash '347chqnshq7vz89nypaa27b6l9g071rgmc50l9f914hdg4fbw3nhyg7v51rndadl322crgvfjd22wpv38p6yc7gywg7cf6ifb2kwm7c' instead of the expected hash '3yicpqj0jicsxp8i0macyjwjmq4l64rwg0saqcj6sbdpvvrps088hmagd6rk1j68rmfp17366bxx6z0d1b3wamb9yi1hsyk3dybndv9'
```

(but only after pulling down many many packages first)

I seem to recall hashes change "quickly" (mentioned somewhere in these expressions)--is that what's going on here, or a missed hash? (or? hehe).

Thanks for working on this, I can at least help test a bit! ^_^
