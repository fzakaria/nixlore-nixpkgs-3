From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: don't skip post-hooks
Date: Sat, 02 Jan 2016 11:21:52 +0000
Message-ID: <12032.c168381514@nixpkgs.nixlore.dev>
In-Reply-To: <12032@nixpkgs.nixlore.dev>
References: <12032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12032#issuecomment-168381514
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a "bug" in this PR. I assumed `$configureScript` is always a simple path, but that turned out to be false in many cases, e.g. perl.
