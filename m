From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Mon, 04 Mar 2019 18:59:39 +0000
Message-ID: <56794.c469378324@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-469378324
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a small note, in 73 and up, this is as simple as enabling `use_vaapi=true` as a GN flag: https://github.com/chromium/chromium/commit/31225b9c5f3f685d65f742dc129241c30c32157c

(in the GH UI, you can see that that commit is present in 73+ builds).

Also, if I had to guess, as a result, the strategy in this PR might not work for beta/dev flavors of the chromium package.
