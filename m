From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Untangle linux headers from glibc
Date: Thu, 16 Jun 2016 08:18:14 +0000
Message-ID: <16266.c226418716@nixpkgs.nixlore.dev>
In-Reply-To: <16266@nixpkgs.nixlore.dev>
References: <16266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16266#issuecomment-226418716
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on merging because then any kernel update would require a stdenv rebuild, and it would slow down building stdenv by requiring a kernel build.
