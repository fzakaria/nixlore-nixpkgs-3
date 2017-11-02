From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon no longer works
Date: Thu, 02 Nov 2017 21:19:15 +0000
Message-ID: <31154.c341561386@nixpkgs.nixlore.dev>
In-Reply-To: <31154@nixpkgs.nixlore.dev>
References: <31154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31154#issuecomment-341561386
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably related to @vcunat's mesa upgrade to 17.1.10 in a7dbf725257b82e65a5b54bbd902a184e80e2ade, and I guess it's the same bug as #30188, which was fixed by upgrading to 17.2.2 in #30196.

I think we need to backport the 17.2.2 upgrade as well then..
