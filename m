From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.3.4 -> 1.4.0
Date: Mon, 04 Dec 2017 10:10:55 +0000
Message-ID: <32301.c348917242@nixpkgs.nixlore.dev>
In-Reply-To: <32301@nixpkgs.nixlore.dev>
References: <32301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32301#issuecomment-348917242
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking through the `vulnix` code (great work!) and saw this one https://github.com/flyingcircusio/vulnix/blob/12c5db6766f0656bb7523bca9d23f8df8da67dab/src/vulnix/derivation.py#L100

That would only match patches in uppercase. We have a whole bunch of CVE patches in nixpkgs that are in lowercase.
