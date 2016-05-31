From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Tue, 31 May 2016 12:42:40 +0000
Message-ID: <15562.c222676756@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222676756
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added some more explanation to the .nix file and squashed the commits into one for merging.

I've tested whether nginx starts when it's configured to use acme using: https://gist.github.com/bobvanderlinden/6c604ccb3f5a0127a117f269a674ae7a. It unfortunately cannot test for real ACME support.
My development server now has a similar addition. It seems to work nicely there.
