From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Compiler Testing
Date: Sun, 13 Aug 2017 21:15:29 +0000
Message-ID: <28247.c322067998@nixpkgs.nixlore.dev>
In-Reply-To: <28247@nixpkgs.nixlore.dev>
References: <28247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28247#issuecomment-322067998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very simple tests tend to be good within builds of packages themselves.  I don't see a difference if it's a stdenv.  Large tests (resource-wise) tend to be better split into a separate build, and there's a recent thread already: #27604.
