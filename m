From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changelog for 14.12 release
Date: Wed, 10 Dec 2014 10:58:00 +0000
Message-ID: <5263.c66435457@nixpkgs.nixlore.dev>
In-Reply-To: <5263@nixpkgs.nixlore.dev>
References: <5263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5263#issuecomment-66435457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `boot.resumeDevice = "8:6";` is no longer supported. Most users will want to leave it undefined, which takes the swap partitions automatically. There is an evaluation assertion to ensure that the string starts with a slash #5280.
