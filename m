From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Wed, 24 Oct 2018 10:41:50 +0000
Message-ID: <46704.c432606356@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-432606356
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I have a solution using cf-private, not ideal but better than creating and maintaining a whole bunch of patches.
