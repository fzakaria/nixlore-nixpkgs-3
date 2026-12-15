From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Tue, 15 Dec 2026 11:56:54 +0000
Message-ID: <560364.c7734046304@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#issuecomment-7734046304
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken your advice and simplified the fetch to a git checkout. By playing with the flags for a sparse checkout, I got the best of both worlds: one source, single hash, and only about 170KiB of downloads.
