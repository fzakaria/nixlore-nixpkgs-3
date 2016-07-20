From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Wed, 20 Jul 2016 16:08:50 +0000
Message-ID: <17015.c233998030@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-233998030
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I do not have AWS access, so I can not test this. AFAIK, initrd takes place before mounting the root partition, so my impression is that it would not work like that.

As I mentioned [previously](https://github.com/NixOS/nixpkgs/pull/15737), I have verified the execution of `growpart` at ~okeanos, a cloud service for the Greek Research and Academic Community, by explicitly installing the cloud-utils package. I had a 2 GB image of NixOS and extended it manually to 40 GB there.
