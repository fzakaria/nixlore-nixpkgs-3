From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 62: openssl-1.1.0i: 2 advisories
Date: Wed, 27 Feb 2019 08:52:59 +0000
Message-ID: <56364.c467777440@nixpkgs.nixlore.dev>
In-Reply-To: <56364@nixpkgs.nixlore.dev>
References: <56364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56364#issuecomment-467777440
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple update to `.0j` would make the patch not apply, and we don't have `1.1.0` on master for quite a long time.  Fortunately, very few our packages use this version and the issues aren't very severe.
