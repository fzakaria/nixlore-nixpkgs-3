From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Sat, 09 Jan 2016 17:22:50 +0000
Message-ID: <11915.c170261297@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-170261297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I wanted to "source all the things", I would be willing to start pulling JAR archives into Nixpkgs.

Assuming you meant to commit the JAR files directly to nixpkgs, they do not belong there. Nixpkgs would be getting too large. We have `fetchurl` and similar functions to fetch stuff.
