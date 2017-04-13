From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.8.0 -> 2.8.1
Date: Thu, 13 Apr 2017 12:40:46 +0000
Message-ID: <24845.c293884057@nixpkgs.nixlore.dev>
In-Reply-To: <24845@nixpkgs.nixlore.dev>
References: <24845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24845#issuecomment-293884057
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is so weird... I just downloaded the archive from all mirrors and they are all good, that's not the issue... (and it is still the same as in the PR)

The only thing I can see is that the curl has a download size of `3246` (bytes?) at the bottom. That is way smaller than it should be... if the output is kB, it is way bigger than it should be (~1.3 MiB). I wonder if the 3246 byte file is a 404 or maybe that Cloudflare page you get every now and then when something is not available?!
