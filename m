From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlFull: Add http2Support for darwin
Date: Sat, 10 Feb 2018 17:36:01 +0000
Message-ID: <34339.c364674565@nixpkgs.nixlore.dev>
In-Reply-To: <34339@nixpkgs.nixlore.dev>
References: <34339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34339#issuecomment-364674565
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So should this be reverted and replaced by the original version that only adds http2 support to `curlFull`, or is there some other fix for the bootstrap tools? (It's unclear to me how the linux version works since it doesn't seem to do anything specific to make nghttp2 available)
